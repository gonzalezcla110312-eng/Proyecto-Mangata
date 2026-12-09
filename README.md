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

## Accesos y documentación

- [Aplicativo completo](https://mangata-frontend-2026.azurewebsites.net/)
- [Portal público: menú y PQRSF](https://mangata-frontend-2026.azurewebsites.net/?cliente=1)
- [API REST](https://mangata-backend-2026-cyhyfkfteteqe5ef.chilecentral-01.azurewebsites.net/)
- [Swagger](https://mangata-backend-2026-cyhyfkfteteqe5ef.chilecentral-01.azurewebsites.net/api-docs)
- [Proyecto académico](https://github.com/gonzalezcla110312-eng/Proyecto-Mangata)
- [Backend](https://github.com/gonzalezcla110312-eng/LogicLab-backend) · [Frontend](https://github.com/gonzalezcla110312-eng/LogicLab-frontend) · [Flutter](https://github.com/gonzalezcla110312-eng/LogicLab-Movil-Flutter)

**Aprendiz:** Claus Mauricio González Avella — SENA, ADSO, ficha 3278643.
