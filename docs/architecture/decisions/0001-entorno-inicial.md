# Decisión 0001: arquitectura inicial y entorno de desarrollo

**Estado:** acordada para el desarrollo inicial.

- API en Python, FastAPI y PyMongo, con pruebas pytest.
- Cliente Flutter evolutivo para web y Android.
- MongoDB y API en Docker Compose; también se ejecutará la API desde PyCharm.
- MongoDB usa volumen persistente y publica su puerto solo en localhost para
  facilitar el acceso con un cliente gráfico.
- Sin autenticación en este entorno exclusivamente local. No es una configuración
  para producción. La API y MongoDB no deben exponerse a redes no confiables.
- El cliente necesita conectividad con el backend. La persistencia en MongoDB no
  implica modo sin conexión, cuentas ni sincronización.

La alternativa de ejecutar la API únicamente en Docker dificultaría su depuración
directa desde el IDE. Los detalles de despliegue y seguridad posteriores quedan abiertos.
