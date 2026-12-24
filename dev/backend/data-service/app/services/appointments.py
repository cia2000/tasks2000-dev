from datetime import timezone

from bson import ObjectId

from app.config import Settings
from app.exceptions import ObjectiveNotFound
from app.models.appointment import AppointmentCreate
from app.repositories.appointments import AppointmentRepository
from app.repositories.objectives import ObjectiveRepository
from app.services.appointment_time import configured_zone, interpret_local_start


class AppointmentService:
    def __init__(self, repository: AppointmentRepository, objectives: ObjectiveRepository, settings: Settings):
        self.repository = repository
        self.objectives = objectives
        self.settings = settings

    def _objective(self, objective_id):
        if objective_id is None:
            return None
        objective = self.objectives.get(str(objective_id))
        if objective is None:
            raise ObjectiveNotFound()
        return objective

    def _response(self, appointment):
        instant = appointment["startInstant"]
        # PyMongo devuelve fechas BSON ingenuas en UTC salvo configuración tz_aware.
        if instant.tzinfo is None:
            instant = instant.replace(tzinfo=timezone.utc)
        start = instant.astimezone(timezone.utc).isoformat(timespec="seconds").replace("+00:00", "Z")
        return {
            "id": appointment["id"], "type": "FIXED", "title": appointment["title"],
            "description": appointment["description"], "status": appointment["status"],
            "startInstant": start, "startTimeZone": appointment["startTimeZone"],
            "objective": self._objective(appointment.get("objectiveId")),
        }

    def create(self, appointment: AppointmentCreate):
        zone = configured_zone(self.settings.appointment_time_zone)
        instant = interpret_local_start(appointment.localStart, appointment.expectedTimeZone, zone)
        objective = self._objective(appointment.objectiveId)
        document = {
            "type": "FIXED", "title": appointment.title, "description": appointment.description,
            "status": "pending", "startInstant": instant, "startTimeZone": zone.name,
        }
        if objective is not None:
            document["objectiveId"] = ObjectId(objective["id"])
        created = self.repository.create(document)
        # No se vuelve a consultar el objetivo tras insertar: un fallo posterior
        # no debe convertir una creación ya realizada en un rechazo conocido.
        result = self._response({**created, "objectiveId": None})
        result["objective"] = objective
        return result

    def pending(self):
        return [self._response(appointment) for appointment in self.repository.pending()]

    def get(self, appointment_id: str):
        appointment = self.repository.get(appointment_id)
        return self._response(appointment) if appointment else None

    def get_objective(self, appointment_id: str):
        appointment = self.repository.get(appointment_id)
        if appointment is None:
            return None
        return {"objective": self._objective(appointment.get("objectiveId"))}

    def set_objective(self, appointment_id: str, objective_id: str | None):
        if self.repository.get(appointment_id) is None:
            return None
        objective = self._objective(objective_id)
        updated = self.repository.set_objective(
            appointment_id, ObjectId(objective["id"]) if objective is not None else None,
        )
        if updated is None:
            return None
        return {"objective": objective}
