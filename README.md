<div align="center">

# PROYECTO MANGATA

### Servicio Nacional de Aprendizaje — SENA

**Claus Mauricio González Avella**

**Ficha 3278643**

Análisis y Desarrollo de Software (ADSO)

</div>

---

## 📚 Evidencias de formación

| Trimestre | Acceso |
| --- | --- |
| Trimestre 1 | [📁 Ver carpeta](Trimestre%201/) |
| Trimestre 2 | [📁 Ver carpeta](Trimestre%202/) |
| Trimestre 3 | [📁 Ver carpeta](Trimestre%203/) |
| Trimestre 4 | [📁 Ver carpeta](Trimestre%204/) |
| Trimestre 5 | [📁 Ver carpeta](Trimestre%205/) |
| Trimestre 6 | [📁 Ver carpeta](Trimestre%206/) |

## 🎯 Objetivo del repositorio

Organizar las actividades, talleres, documentos, códigos y evidencias desarrollados durante los seis trimestres del programa de formación ADSO.

## MANGATA — Sistema integral de gestión de restaurantes

Proyecto formativo del sexto trimestre, diciembre de 2026. Permite administrar mesas, pedidos, cocina, pagos, platillos, menú, reservaciones y PQRSF. El portal público permite consultar el menú y enviar solicitudes sin iniciar sesión.

### Arquitectura

```mermaid
flowchart TD
 U[Navegador / QR] -->|HTTPS| F[Azure App Service - React]
 U -->|API HTTPS| B[Azure App Service - Node.js]
 B -->|TLS| D[Azure MySQL]
 B -->|Identidad administrada| S[Azure Blob Storage]
 G[GitHub Actions] -. despliega .-> F
 G -. despliega .-> B
```

### Entregables del sexto trimestre

1. Informe de pruebas de software.
2. Plan de instalación, respaldo, migración y capacitación.
3. Modelo de calidad.
4. Manuales de instalación, técnico y usuario.
5. Arquitectura y diagrama UML de despliegue.
6. Control de versiones.
7. Plan de costos.

Consultar las carpetas de evidencias del repositorio. Los documentos actualizados deben incorporarse y comprobarse antes de la entrega definitiva.

### Guía para el jurado

Abrir el aplicativo completo para evaluar los perfiles de administrador, mesero y cocinero. Solicitar las credenciales de evaluación al aprendiz por un canal privado. Abrir el portal público para consultar el menú y probar PQRSF sin cuenta. Consultar Swagger para revisar la API y Actions en los repositorios técnicos para verificar los despliegues.

Evidencias históricas: 542 pruebas Jest, 37 aserciones Postman y persistencia de fotografías tras redespliegue. El 9 de diciembre se verificaron las rutas raíz, platillos y tipos PQRSF con HTTP 200.

## Guía de inicio y ejecución en Microsoft Azure

MANGATA está desplegado en la nube. Para utilizar el sistema no es necesario iniciar Visual Studio Code, ejecutar comandos npm ni mantener encendido el computador del desarrollador.

### 1. Verificación de infraestructura (responsable técnico)

Ingresar a [Azure Portal](https://portal.azure.com/) con una cuenta autorizada.

| Servicio | Grupo de recursos | Verificación |
| --- | --- | --- |
| mangata-frontend-2026 | MANGATA-RG | App Service en ejecución |
| mangata-backend-2026 | MANGATA-RG | App Service en ejecución |
| mysql-cafeteria-sena-2026 | rg-cafeteria-sena | Servidor MySQL disponible; base logiclab_migracion |
| mangataimagenes2026 | MANGATA-RG | Cuenta de almacenamiento disponible; contenedor privado platillos |

Si un App Service está detenido, seleccionar Iniciar y esperar a que esté disponible. Si MySQL está detenido, iniciarlo desde su recurso. Blob Storage no requiere arranque manual. El acceso al portal de Azure está reservado al responsable autorizado; el jurado no necesita una cuenta Azure para utilizar el aplicativo.

### 2. Acceso y comprobación funcional

1. Abrir el [backend](https://mangata-backend-2026-cyhyfkfteteqe5ef.chilecentral-01.azurewebsites.net/) y comprobar que responde con HTTP 200 y el estado de la API en línea.
2. Abrir el [aplicativo completo](https://mangata-frontend-2026.azurewebsites.net/) desde un navegador.
3. Iniciar sesión con las credenciales de evaluación suministradas por un canal privado.
4. Demostrar el flujo de pedidos: mesero, cocina, entrega, pago y liberación de mesa.
5. Abrir el [portal del cliente](https://mangata-frontend-2026.azurewebsites.net/?cliente=1) o escanear su QR para consultar el menú y registrar PQRSF sin iniciar sesión.
6. Consultar [Swagger](https://mangata-backend-2026-cyhyfkfteteqe5ef.chilecentral-01.azurewebsites.net/api-docs) para revisar la documentación de la API.

### 3. Ejecución local frente a ejecución en la nube

| Aspecto | Local | Azure |
| --- | --- | --- |
| Backend | npm start o npm run dev | Arranque gestionado por App Service |
| Frontend | npm run dev | Archivos compilados servidos por App Service |
| Computador del desarrollador | Debe permanecer encendido | No es necesario |
| Acceso público | Requiere configuración adicional | HTTPS mediante URL pública |

Para ejecutar localmente, consultar los README de los repositorios técnicos y configurar las variables de entorno correspondientes. No publicar contraseñas, tokens ni archivos .env.

### 4. Diagnóstico básico

- Si el aplicativo tarda en responder, esperar y volver a comprobar la API; los servicios pueden experimentar arranque en frío.
- Si la API no responde, revisar el estado del App Service, sus registros y la conectividad con MySQL.
- Si faltan fotografías, revisar el contenedor privado y los permisos de la identidad administrada del backend.
- Para revisar un despliegue, consultar GitHub Actions en los repositorios técnicos. No es necesario redesplegar para cada uso del sistema.

### 5. Explicación para la sustentación

El frontend React se descarga al navegador mediante HTTPS. Desde el navegador se realizan solicitudes a la API REST de Node.js. El backend consulta MySQL mediante TLS y accede al almacenamiento privado de fotografías mediante identidad administrada. GitHub Actions automatiza las pruebas, la compilación y el despliegue según el flujo de cada repositorio. La disponibilidad del sistema depende de los servicios de Azure y de la conexión a Internet, no del computador del aprendiz.

## Accesos y documentación

- [Aplicativo completo](https://mangata-frontend-2026.azurewebsites.net/)
- [Portal público: menú y PQRSF](https://mangata-frontend-2026.azurewebsites.net/?cliente=1)
- [API REST](https://mangata-backend-2026-cyhyfkfteteqe5ef.chilecentral-01.azurewebsites.net/)
- [Swagger](https://mangata-backend-2026-cyhyfkfteteqe5ef.chilecentral-01.azurewebsites.net/api-docs)
- [Proyecto académico](https://github.com/gonzalezcla110312-eng/Proyecto-Mangata)
- [Backend](https://github.com/gonzalezcla110312-eng/LogicLab-backend) · [Frontend](https://github.com/gonzalezcla110312-eng/LogicLab-frontend) · [Flutter](https://github.com/gonzalezcla110312-eng/LogicLab-Movil-Flutter)

**Aprendiz:** Claus Mauricio González Avella — SENA, ADSO, ficha 3278643.
