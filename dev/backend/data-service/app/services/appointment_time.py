import re
from dataclasses import dataclass
from datetime import datetime, timezone
from zoneinfo import ZoneInfo, ZoneInfoNotFoundError


class AppointmentTimeError(Exception):
    def __init__(self, status: int, code: str, message: str):
        super().__init__(message)
        self.status = status
        self.code = code
        self.message = message


@dataclass(frozen=True)
class AppointmentZone:
    # La misma referencia se utiliza para comparar, interpretar y conservar.
    name: str
    zone: ZoneInfo


def configured_zone(name: str | None) -> AppointmentZone:
    if not name:
        raise AppointmentTimeError(503, "TIME_ZONE_UNAVAILABLE", "La zona horaria no está disponible.")
    try:
        return AppointmentZone(name, ZoneInfo(name))
    except (ZoneInfoNotFoundError, ValueError):
        raise AppointmentTimeError(503, "TIME_ZONE_UNAVAILABLE", "La zona horaria no está disponible.") from None


def interpret_local_start(local_start: str, expected_zone: str, zone: AppointmentZone) -> datetime:
    """Interpreta una hora local con la referencia de zona capturada por operación."""
    if expected_zone != zone.name:
        raise AppointmentTimeError(409, "TIME_ZONE_CHANGED", "La zona configurada ha cambiado. Revisa la hora antes de continuar.")
    if not isinstance(local_start, str) or not re.fullmatch(r"[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}", local_start):
        raise AppointmentTimeError(422, "VALIDATION_ERROR", "La fecha y hora local no son válidas.")
    try:
        local = datetime.strptime(local_start, "%Y-%m-%dT%H:%M")
        # Una hora válida debe sobrevivir a la ida y vuelta por UTC. Dos
        # instantes distintos válidos representan una hora ambigua.
        candidates = set()
        for fold in (0, 1):
            instant = local.replace(tzinfo=zone.zone, fold=fold).astimezone(timezone.utc)
            if instant.astimezone(zone.zone).replace(tzinfo=None) == local:
                candidates.add(instant)
    except (ValueError, OverflowError):
        raise AppointmentTimeError(422, "VALIDATION_ERROR", "La fecha y hora local no son válidas.") from None
    if not candidates:
        raise AppointmentTimeError(422, "LOCAL_TIME_NONEXISTENT", "La hora local no existe; elige otra hora.")
    if len(candidates) > 1:
        raise AppointmentTimeError(422, "LOCAL_TIME_AMBIGUOUS", "La hora local es ambigua; elige otra hora.")
    return candidates.pop()
