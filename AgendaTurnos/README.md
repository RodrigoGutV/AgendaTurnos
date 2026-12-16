# AgendaTurnos
Portal estático de información y solicitud simulada de horas médicas. Proyecto académico, sin API, base de datos ni datos personales.

## Requisitos
- Git, VS Code, Docker Desktop iniciado con contenedores Linux y un navegador.
- Cuenta GitHub para publicar el repositorio público y ejecutar GitHub Actions.

## Ejecución local (PowerShell o CMD)
Desde la raíz del repositorio:
```
docker build -t agendaturnos:local .
docker run -d --name agendaturnos -p 127.0.0.1:8080:80 agendaturnos:local
docker ps
curl.exe -i http://localhost:8080/
curl.exe -i http://localhost:8080/verificacion.html
docker logs agendaturnos
docker stats --no-stream agendaturnos
```
Abrir http://localhost:8080 y http://localhost:8080/verificacion.html.
La segunda ruta debe mostrar AGENDA_TURNOS_OK y devolver HTTP 200.
El formulario es ilustrativo y está deshabilitado. El indicador general es estático.

En Git Bash también se puede ejecutar la prueba automatizada:
```
bash scripts/verificar.sh
```

Para detener y eliminar únicamente el contenedor del proyecto:
```
docker rm -f agendaturnos
```

## Integración y despliegue continuo
El archivo .github/workflows/ci-cd.yml define tres jobs: build, test y deploy.
Build guarda la imagen etiquetada con el SHA del commit como artefacto. Test y deploy descargan exactamente esa imagen. El deploy solo se ejecuta con push a main tras superar las pruebas. Se ejecuta en un runner temporal de GitHub Actions, sin publicar la web en internet. El contenedor se elimina al finalizar el job.

## Seguridad
No se requieren secretos ni credenciales. No ingresar datos reales en el portal ni publicarlos en el repositorio. El archivo .gitignore excluye archivos comunes con secretos y evidencias locales; verificar el contenido antes de hacer commit. El puerto se vincula a la interfaz de loopback.

## Portafolio técnico
Consultar docs/actividad-1.md. Incorporar las capturas y resultados reales conforme avance cada actividad.
