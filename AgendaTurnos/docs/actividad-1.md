# Portafolio técnico – Actividad 1. Diseño del pipeline CI/CD

## Objetivo
Automatizar la construcción, validación y despliegue de AgendaTurnos, evitando depender exclusivamente de la visualización manual de la página.

## Flujo
Cambio de código → Push o Pull Request → BUILD → TEST → decisión de despliegue → DEPLOY simulado → verificación HTTP y registro de evidencia → limpieza.

| Job | Steps principales | Validación | Condición de bloqueo |
| --- | --- | --- | --- |
| build | Checkout, docker build, docker image save, upload-artifact | Imagen construida con el código de la revisión | Error de construcción o conservación del artefacto |
| test | Checkout, download-artifact, docker load/run, script verificar.sh, logs y limpieza | HTTP 200 en /, /styles.css y /verificacion.html, marcadores del contenido | Fallo del build, error en contenedor, HTTP distinto de 200 o marcador ausente |
| deploy | Checkout, download-artifact, docker load/run, verificación, evidencia y limpieza | Misma imagen validada ejecutada en desarrollo simulado | Test fallido o evento que no sea push en main; una falla de verificación impide aprobar el despliegue |

El workflow se activa con push en cualquier rama y pull request dirigido a main. Los jobs se coordinan con needs. La imagen se identifica mediante el SHA de GitHub y se transfiere como artefacto para evitar reconstrucciones distintas. El entorno simulado usa un runner temporal y no publica un servicio externo.

## Evidencia pendiente de incorporar
- Figura 1: estructura del repositorio en VS Code, incluyendo el workflow.
- Figura 2: repositorio público en GitHub mostrando el código y el commit.
- Figura 3: detalle del workflow con build, test y deploy y su estado real.
- Figura 4: step de verificación con estados HTTP y contenido esperado.

Insertar las capturas legibles en el informe final y describir los resultados observados. Hasta ejecutar el flujo no es posible declarar aprobada la versión ni afirmar valores de CPU, memoria o latencia.

## Alcance
Las pruebas HTTP son básicas: no comprueban reservas reales, rendimiento bajo carga ni seguridad integral. El formulario no implementa envío. El estado de la portada es demostrativo. La etiqueta de Nginx fija una línea de versión, pero puede actualizarse dentro de esa línea; para mayor reproducibilidad se puede fijar el digest en una mejora posterior.

## Referencias
- https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax
- https://docs.github.com/en/actions/tutorials/store-and-share-data
- https://docs.docker.com/reference/cli/docker/image/save/
- https://docs.docker.com/reference/cli/docker/image/load/
