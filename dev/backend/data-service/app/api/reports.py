from fastapi import APIRouter


# === ROUTER DE EJEMPLO === #
# Este router ilustra cómo incorporar otro conjunto de rutas.
# No implementa informes reales ni consulta o modifica la base de datos.
router = APIRouter(prefix="/api/v1/reports", tags=["reports"])


# [Listar informes] GET /api/v1/reports
# - Ejemplo didáctico: devuelve siempre una lista vacía.
# - Para crear una funcionalidad real, define sus modelos y lógica y añade
#   las pruebas necesarias antes de utilizarla como API de informes.
@router.get("", response_model=list[dict])
def list_reports():
    """Ejemplo didáctico: devuelve una lista vacía; no consulta informes."""
    return []
