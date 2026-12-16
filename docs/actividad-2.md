# Portafolio técnico – Actividad 2. Implementación y despliegue controlado

## Objetivo
Ejecutar AgendaTurnos mediante Docker Compose y validar dos ejecuciones de GitHub Actions: pull request hacia main (build y test exitosos; deploy omitido), y push a main (build, test y deploy exitosos).

## Implementación
El archivo compose.yaml define el servicio web, su imagen y el puerto 8080 vinculado a loopback. El healthcheck consulta la ruta de verificación en el contenedor y busca AGENDA_TURNOS_OK. El workflow conserva los jobs build y test de la actividad anterior. Deploy depende de test, usa la imagen validada por SHA, comprueba Compose, inicia el servicio sin reconstrucción, verifica HTTP y contenido, registra estado, logs y métricas, y limpia los contenedores incluso si una prueba falla. El entorno de Actions es temporal; no publica la aplicación en internet.

## Evidencia local (PowerShell)
Desde la raíz del repositorio, con Docker Desktop iniciado, detener el contenedor standalone anterior si todavía ocupa el puerto 8080.

```
docker compose config
docker compose up -d --build --wait
docker compose ps
curl.exe -i http://localhost:8080/verificacion.html
```

Abrir http://localhost:8080 y http://localhost:8080/verificacion.html en el navegador. Registrar las respuestas reales.

```
docker compose down
docker compose ps -a
```

## Ejecución de CI/CD
Con main actualizado y el repositorio público creado, crear una rama de trabajo antes de incorporar los archivos de la Actividad 2. Hacer commit y push de la rama. Crear un Pull Request cuya base sea main. Esperar los checks satisfactorios. Capturar el resumen y los detalles de build y test. Integrar el PR con Merge Pull Request y verificar la nueva ejecución por push a main. Capturar el resumen y detalles del deploy.

## Registro de evidencia (por completar con capturas reales)
| Figura | Evidencia a integrar | Resultado |
| --- | --- | --- |
| 1 | docker compose up -d --build --wait | Pendiente |
| 2 | docker compose ps con estado y puerto | Pendiente |
| 3 | Portal en navegador con URL visible | Pendiente |
| 4 | curl.exe y verificacion.html con respuesta | Pendiente |
| 5 | Workflow de evento pull_request y resumen Build + Test | Pendiente |
| 6 | Detalle de steps Build y Test | Pendiente |
| 7 | Workflow de evento push a main y resumen Build + Test + Deploy | Pendiente |
| 8 | Deploy: estado, HTTP, contenido y limpieza | Pendiente |

## Control de avance
El atributo needs impide la ejecución de test cuando build falla, y evita el deploy cuando test falla. La condición if de deploy restringe el despliegue a push en main: los PR se validan, pero no se despliegan. always() se aplica a los steps de evidencia y limpieza para que se intenten ejecutar incluso si un step anterior falla. El workflow falla si la verificación o la limpieza obligatoria no concluyen correctamente.

## Resultado
Completar con las capturas reales, URL del repositorio, identificadores de las dos ejecuciones y resultados observados. No afirmar éxito hasta disponer de evidencia de GitHub Actions y Docker Desktop.
