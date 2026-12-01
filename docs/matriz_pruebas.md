# Matriz de pruebas funcionales

## Identificacion

- Nombre completo del estudiante: **Completar antes de entregar**
- Fecha de ejecucion parcial: **30 de noviembre de 2026**
- Entorno: **Emulador Android**

| ID | Resultado obtenido | Estado | Observaciones |
|---|---|---|---|
| P01 | Se mostro "No hay productos registrados". | Aprobada | Captura [E1](evidencias/E1_lista_vacia.png). |
| P02 | Se registro Cuaderno con descripcion Rayado, precio 3.50 y cantidad 25. | Aprobada | Captura [E7](evidencias/E7_persistencia.png). |
| P03 | Se verificaron nombre, descripcion, precio y cantidad en el producto. | Aprobada | Captura [E7](evidencias/E7_persistencia.png). |
| P04 | Se consultaron Cuaderno y Lapiz en orden alfabetico. | Aprobada | Captura [E7](evidencias/E7_persistencia.png). |
| P05 | Pendiente de verificar el cambio conjunto de precio y cantidad. | Pendiente | Se actualizo la cantidad; falta completar el caso con ambos campos. |
| P06 | Se confirmo la eliminacion de un producto. | Aprobada | Se uso Lapiz en lugar de Regla; dialogo en [E5](evidencias/E5_confirmar_eliminacion.png). |
| P07 | Se cancelo la eliminacion y el producto siguio en la lista. | Aprobada | Verificado posteriormente en [E7](evidencias/E7_persistencia.png). |
| P08 | El formulario rechazo el guardado sin nombre. | Aprobada | Captura [E6](evidencias/E6_validaciones.png). |
| P09 | Pendiente de ejecucion. | Pendiente | Ingresar abc como precio. |
| P10 | Pendiente de ejecucion. | Pendiente | Ingresar -5 como precio. |
| P11 | Pendiente de ejecucion. | Pendiente | Ingresar 2.5 y -1 como cantidad. |
| P12 | Pendiente de ejecucion. | Pendiente | Guardar sin descripcion y verificar Sin descripcion. |
| P13 | Se cerro el proceso de la aplicacion. | Aprobada | Cierre forzado del proceso para simular el reinicio. |
| P14 | La aplicacion volvio a abrir correctamente. | Aprobada | Captura posterior al reinicio en [E7](evidencias/E7_persistencia.png). |
| P15 | Cuaderno y Lapiz conservaron sus datos tras reiniciar. | Aprobada | Comparacion antes/despues; captura [E7](evidencias/E7_persistencia.png). |
| P16 | Tras eliminar todos los productos y reiniciar, la lista quedo vacia. | Aprobada | Captura [E8](evidencias/E8_lista_vacia_tras_reinicio.png). |

**Importante:** Esta ejecucion parcial no reemplaza los casos pendientes. Completa
P05 y P09-P12, adjunta evidencia adicional si se requiere y completa el nombre
del estudiante antes de entregar.
