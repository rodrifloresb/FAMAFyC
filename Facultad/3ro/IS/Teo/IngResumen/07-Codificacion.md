# Codificacion.

Se debe implementar el **diseño** de la mejor manera posible.
**Obj**: Reducir los costos de testing y mantenimiento.
**Sol**: Dado que los programadores pasan significativamente mas tiempo leyendo codigo que escribiendolo, se debe realizar codigo facil de leer y comprender. 

## Principios y pautas para la programacion
### Programacion estructurada
Principios para conseguir simplificar el flujo de control, facilitando en consecuencia la **compresion de los programas**.
Busca que la **estructura dinámica** (orden de ejecución) sea idéntica a la **estructura estática** (orden del código escrito), garantizando construcciones con **única entrada y única salida**

Para mostrar que un programa es **correcto** debemos mostrar que el **comportamiento** dinamico es el **esperado.**

**Obj**: Simplificar la estructura de los programas de manera que sea facil razonar sobre ellos.
**Sol**: Escribir *programas cuya estructura dinamica sea similar a la estatica.*

### Ocultamiento de la informacion
En general el software tiene estructuras de datos que **guardan informacion**, pero solo ciertas operaciones **manipulan esta informacion**.

La informacion solo debe estar *expuesta* para estas pocas operaciones.
> Reduce el acoplamiento.

## Proceso de codificacion
Comienza cuando la especificacion del diseño de los modulos esta disponible.
- top-down: Los modulos de niveles superiores se desarrollan primero.
- bottom-up: Los modulos de los niveles inferiores se desarrollan primero.

**Procesos de codificacion:**
- **Basico**:
	- Escribir codigo del modulo.
	- Realizar test de unidad
	- Si hay error, arreglar bug y repetir test.
- **Codificacion incremental:**
	- Especificacion del modulo.
	- Escribir el codigo de la nueva funcionalidad.
	- Realizar tests para la nueva funcionalidad.
	- Correr test viejos y nuevos.
	- Si hay errores, fixear codigo.
	- Si no cubre toda la especificacion, seguir implementando.
	 ![[{15C7CEA4-8A49-4AAA-A9F4-7ED4AED9020E} 1.png|547]]
- **Desarrollo dirigido por test (TDD)**:
	- Especificacion del modulo.
	- Primero se escriben los test (*scripts*) y luego se **escribe** el codigo **suficiente** para pasar los test.
	- Se corren tanto test viejos como los nuevos, si hay errores fixea y sino continua.
	- Comprueba si el codigo puede mejorarse.
	- Por ultimo comprueba que se cubran todo el requerimiento.
	- Se realiza de forma incremental.
	- La completitud del codigo depende de cuan exhaustivo sean los casos de test.
		![[{4BEE90C6-BBC7-4CFF-A972-F75CA82875C3}.png|528]]
- **Programacion de a pares:**
	- El codigo se escribe en conjunto.
	- Una persona suele tipear el codigo y la otra revisa activamente.
	- Mejor diseño de algoritmos/estructuras de datos/logica.

## Refactorizacion
Es una tecnica para mejorar el diseño del codigo existente. Simplificandolo y mejorando su comprension.
Se realiza sobre un codigo completamente funcional sin agregar nuevas caracteristicas.

Se busca:
- Reducir acoplamiento.
- Incrementar cohesion.
- Mejorar respuesta a los principios SOLID.

**Tipos de refactorizacion mas comunes:**
- *Metodos.*
	- Extraccion de metodos: Si el metodo es demasiado largo o retorna un valor y a su vez cambia el estado del objeto, entonces se divide en metodos mas cortos. 
	- Agregar/eliminar parametros: 
		- Agregar solo si los parametros existentes no proveen la informacion necesaria.
		- Eliminar si son parametros que no se utilizan.
- *Clases.*
	- Desplazamiento de metodos: Si un metodo interactua demasiado con los objetos de otra clase es conveniente mover el metodo a esa otra clase.
	- Desplazamiento de atributos: Si un atributo se usa mas en otra clase, moverlo a esta clase.
	- Extraccion de clases: Si una clase agrupa multiples conceptos, separar cada concepto en una clase distinta.
	- Reemplazar valores de datos por objetos: Si una colección de atributos se transforma en una entidad lógica, separarlos como una clase y definir objetos para accederlos.
- *Jerarquia de clases.*
	- Reemplazar condicionales con polimorfismos: Si el comportamiento depende de algún indicador de tipo, no se está explotando el poder de la OO. Reemplazar tal análisis de casos a través de una jerarquía de clases apropiada.
	- Subir metodos/atributos: Los elementos comunes deben pertenecer a la **superclase**. Si la funcionalidad o atributo está duplicado en las **subclases**, pueden subirse a la superclase.
## Verificacion
Tecnicas:
- **Inspeccion de codigo.**
	- Se aplica luego de haber compilado, testeado y chequeado con herramientas de analisis estatico.
	- El revisor se enfoca en encontrar defectos y bugs en el codigo.
	- Son muy efectivos y usados en la industria.
	- Se utilizan listas de control para enfocar la atencion.
- **Test de unidad (TU).**
	- Es testing enfocado en el modulo escrito por un programador.
	- Usualmente lo realiza el mismo programador.
	- Requiere caso de test para el modulo.
	- Tambien requiere de la escritura de "drivers" que ejecuten el modulo con los casos de test.
	- Existen herramientas que proveen los drivers y permiten "correr" los test. Al finalizar, cada caso de test retorna *pass* o *fail*.
- **Analisis estatico.**
	- Existen herramientas que permiten analizar los programas fuentes y verificar la existencia de problemas.
	- No pueden encontrar todos los bugs y en ocasiones dan "falsos positivos".
	- Son efectivos con bugs del tipo :
		- memory leaks.
		- codigo muerto.
		- punteros colgando.
- **Metodos formales**.
	- Apuntan a la demostracion de los programas
		- Logica de Hoare.
		- Tecnicas de derivacion.
	- La escalabilidad es el cuello de botella.

---