# Pruebas de funcionamiento – Glow Curl App

**Evidencia:** GA7-220501096-AA2-EV02  
**Entorno de pruebas:** macOS, Java 17, Maven y Apache Tomcat 10.1.

## Objetivo

Verificar el correcto funcionamiento del módulo de gestión de clientes y comprobar que cumple con las funcionalidades establecidas.

## Resultados de las pruebas
 
| Prueba            | Resultado esperado           | Resultado obtenido                    | Estado  |
|-------------------|------------------------------|---------------------------------------|---------|
| Registrar cliente | Guardar un nuevo cliente     | Cliente registrado correctamente      | Exitoso |
| Editar cliente    | Actualizar sin duplicar      | Información actualizada correctamente | Exitoso |
| Eliminar cliente  | Eliminar el registro         | Cliente eliminado correctamente       | Exitoso |
| Correo duplicado  | Impedir registros duplicados | El sistema rechaza el correo repetido | Exitoso |
| Buscar y filtrar  | Mostrar coincidencias        | Resultados correctos                  | Exitoso |
| Reiniciar Tomcat  | Conservar los registros      | Información almacenada correctamente  | Exitoso |

## Conclusión

Las pruebas realizadas permitieron comprobar el correcto funcionamiento del módulo de gestión de clientes. Se verificaron las operaciones de registro, consulta, actualización y eliminación, así como las validaciones y la persistencia de los datos.

Se completaron satisfactoriamente las seis pruebas establecidas.