# Pruebas del prototipo

La [guía de desarrollo](development.md) explica cómo preparar los entornos y
los puertos. Los siguientes comandos son para Linux o macOS.

## Servicio de datos

Desde `dev/backend/data-service/`, con el entorno `.venv` preparado e
instaladas las dependencias `.[test]`:

```bash
.venv/bin/python -m pytest
```

Las pruebas de integración que necesitan MongoDB **se omiten** si no se
proporciona `TEST_MONGODB_URI`; comprueba el resumen de pytest y no presentes
las pruebas omitidas como superadas.

Para incluirlas, arranca MongoDB con Compose y utiliza su puerto **anfitrión**
efectivo. Por ejemplo, con el valor predeterminado de Compose:

```bash
TEST_MONGODB_URI=mongodb://127.0.0.1:27017 .venv/bin/python -m pytest
```

Cada prueba de integración genera una base con nombre exclusivo
`tasks2000_test_<identificador>` y elimina únicamente los documentos temporales
que crea; no borra bases ni colecciones. No uses ese prefijo para bases de
desarrollo. Antes de ejecutar las pruebas contra cualquier servidor, comprueba
su dirección y asegúrate de que está autorizado y es apropiado para pruebas.

## Cliente Flutter

Desde `dev/clients/flutter/`, tras `flutter pub get`:

```bash
flutter analyze
flutter test
```

Las pruebas del cliente utilizan HTTP simulado; no sustituyen la comprobación
del recorrido completo con Flutter, API y MongoDB en ejecución. La prueba web
o Android manual tampoco sustituye la evaluación de uso con personas.

## Contrato OpenAPI

La API publica el contrato generado en `/openapi.json`. También se mantiene
una copia versionada en `docs/api/openapi.json`. Tras modificar rutas o modelos,
puedes actualizarla desde `dev/backend/data-service/`:

```bash
.venv/bin/python -c 'import json; from pathlib import Path; from app.main import app; Path("../../../docs/api/openapi.json").write_text(json.dumps(app.openapi(), ensure_ascii=False, indent=2) + "\n")'
```

Revisa los cambios del contrato junto con las pruebas. Registra los resultados
y limitaciones de tu versión en los artefactos del ciclo correspondientes;
no declares cumplidos criterios o evaluaciones que no se hayan comprobado.
