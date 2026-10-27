# Codificacion.

Se debe implementar el diseño de la mejor manera posible. Afecta fuertemente al testing y el mantenimiento.

Obj: Reducir los costos de testing y mantenimiento.
Para eso: Codigo facil de leer y comprender. 

### Programacion estructurada
Simplifica el flujo de control, facilitando en consecuencia la **compresion de los programas** asi como el razonamiento.

Un programa tiene:
- Estructura *estatica*: es el orden de las sentencias en el codigo.
- Estructura *dinamica*: es el orden en el cual las sentencias se ejecutan.

Para mostrar que un programa es **correcto** debemos mostrar que el **comportamiento** dinamico es el **esperado.**

Obj: Simplificar la estructura de los programas de manera que sea facil razonar sobre ellos. Se logra escribiendo *programas cuya estructura dinamica sea similar a la estatica.*

### Ocultamiento de la informacion

En general el software tiene estructuras de datos que **guardan informacion**, pero solo ciertas operaciones **manipulan esta informacion**.

La informacion solo debe estar *expuesta* para estas pocas operaciones.
- Reduce el acoplamiento.

