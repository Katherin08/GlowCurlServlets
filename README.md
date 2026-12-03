# Glow Curl App – Módulo de gestión de clientes

## Información del proyecto

**Aprendiz:** Katherin Shaiel Villegas Tamara  
**Programa:** Análisis y Desarrollo de Software  
**Institución:** SENA  
**Evidencia:** GA7-220501096-AA2-EV02  
**Actividad:** Módulos de software codificados y probados.

## Descripción

Glow Curl App es una aplicación web orientada a la gestión de clientes de un establecimiento especializado en el cuidado del cabello.

El módulo permite administrar la información de los clientes mediante una interfaz sencilla, moderna y adaptable a diferentes dispositivos.

## Funcionalidades

- Registro de clientes.
- Consulta y búsqueda de clientes.
- Edición y eliminación de registros.
- Filtros por tipo de cabello.
- Estadísticas de clientes.
- Validación de formularios y correos duplicados.
- Almacenamiento persistente local.

## Tecnologías utilizadas

- Java 17.
- Apache Maven.
- Apache Tomcat 10.1.
- Java Servlets con métodos GET y POST.
- JSP.
- HTML y CSS.
- Git y GitHub.

## Instrucciones de ejecución

1. Descargar o clonar el repositorio.
2. Abrir la carpeta del proyecto desde la terminal.
3. Ejecutar el comando `bash ejecutar.sh`.
4. Acceder a http://localhost:8080/GlowCurl/.

## Almacenamiento de información

Los registros se almacenan localmente en el archivo `~/.glowcurl/clientes.tsv`.

El sistema corresponde a un prototipo académico sin autenticación ni base de datos. Para las pruebas se deben utilizar datos ficticios.

## Control de versiones

El proyecto utiliza Git y GitHub para gestionar el código fuente y mantener el historial de cambios.

**Repositorio:**  
https://github.com/Katherin08/GlowCurlServlets

## Objetivo de la evidencia

Demostrar la implementación de un módulo de software web mediante Java Servlets, formularios HTML, métodos GET y POST, elementos JSP y herramientas de control de versiones.