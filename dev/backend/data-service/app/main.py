from contextlib import asynccontextmanager

from fastapi import FastAPI, Request
from fastapi.exceptions import RequestValidationError
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse
from pymongo import MongoClient
from pymongo.errors import PyMongoError

from app.config import Settings
from app.api.tasks import TaskAlreadyCompleted, TaskNotFound, router as tasks_router


# === APP + API === #
def create_app(settings: Settings | None = None) -> FastAPI:
    settings = settings or Settings.from_env()

    # Gestiona el ciclo de vida del cliente de MongoDB.
    # - El decorador convierte esta función en un gestor de contexto
    # asíncrono que FastAPI puede utilizar como lifespan
    @asynccontextmanager
    async def lifespan(app: FastAPI):
        # Configura el cliente Mongo para conectar con MONGO_URI:
        # - Crear el cliente no garantiza que ya se haya establecido o
        # comprobado una conexión. PyMongo puede conectar en segundo
        # plano y descubrir que la base de datos no está disponible
        # al realizar una operación posterior.
        # - El límite 2000 indica el tiempo máximo, en milisegundos,
        # que esperará para seleccionar un servidor adecuado durante
        # una operación.
        client = MongoClient(settings.mongodb_uri, serverSelectionTimeoutMS=2000)
        # Obtiene una referencia a la base de datos indicada y la guarda en
        # el estado compartido de FastAPI. Esto permite que otras partes de
        # la aplicación accedan a ella,
        app.state.database = client[settings.mongodb_database]
        try:
            # Marca el punto en el que termina la preparación y FastAPI comienza
            # a atender peticiones. El código de la función queda suspendido mientras
            # la aplicación está en funcionamiento.
            yield
        finally:
            # Cierra el cliente cuando se cierra el API
            client.close()

    # Configura la API con FastAPI
    app = FastAPI(title="Tasks2000 Data Service", version="0.1.0", lifespan=lifespan)
    # Añade un middleware que intercepta las salidas y añade la cabera para CORS
    app.add_middleware(
        CORSMiddleware,
        allow_origins=list(settings.cors_origins),
        allow_methods=["*"],
        allow_headers=["*"],
    )

    # --- MANEJADORES EXCEPCIONES API --- #
    # Error en validación
    @app.exception_handler(RequestValidationError)
    async def validation_error(request: Request, exc: RequestValidationError):
        details = [
            {"field": ".".join(str(part) for part in error["loc"] if part not in ("body", "query")),
             "message": error["msg"].removeprefix("Value error, ")}
            for error in exc.errors()
        ]
        return JSONResponse(status_code=422, content={"error": {
            "code": "VALIDATION_ERROR",
            "message": "Los datos de la petición no son válidos.",
            "details": details,
        }})

    # Tarea no encontrada
    @app.exception_handler(TaskNotFound)
    async def task_not_found(request: Request, exc: TaskNotFound):
        return JSONResponse(status_code=404, content={"error": {
            "code": "TASK_NOT_FOUND", "message": "No se ha encontrado la tarea.", "details": [],
        }})

    # Error PyMongo
    @app.exception_handler(PyMongoError)
    async def database_unavailable(request: Request, exc: PyMongoError):
        return JSONResponse(status_code=503, content={"error": {
            "code": "DATABASE_UNAVAILABLE",
            "message": "No se puede acceder a la base de datos.",
            "details": [],
        }})

    # Tarea ya completada
    @app.exception_handler(TaskAlreadyCompleted)
    async def task_completed(request: Request, exc: TaskAlreadyCompleted):
        return JSONResponse(status_code=409, content={"error": {
            "code": "TASK_ALREADY_COMPLETED",
            "message": "No se puede clasificar una tarea completada.",
            "details": [],
        }})

    # --- ROUTER --- #
    # Task Router
    app.include_router(tasks_router)

    # --- API ENTRY POINTS --- #
    # Health/live
    @app.get("/health/live", tags=["health"])
    def live():
        return {"status": "ok"}

    # Health/ready
    @app.get("/health/ready", tags=["health"])
    def ready(request: Request):
        try:
            request.app.state.database.command("ping")
        except PyMongoError:
            return JSONResponse(
                status_code=503,
                content={"error": {
                    "code": "DATABASE_UNAVAILABLE",
                    "message": "No se puede acceder a la base de datos.",
                    "details": [],
                }},
            )
        return {"status": "ok"}

    return app


# === RUN === #
app = create_app()
