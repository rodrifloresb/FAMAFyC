**Input de la fase** : SRS, Descripcion de las vistas arquitectonicas.
**Output de la fase** : Diseño que se utilizara para implementar el sistema.

¿Que es? Es el desplazamiento del ***dominio del problema al dominio de la solucion***.

Objetivo : encontrar el mejor diseño posible.
Criterios de evalucion : usualmente subjetivos y no cuantificables.
- Correcion : Todos los requerimientos estan contemplados en el diseño.
- Eficiencia : Uso apropiado de los recursos.
- Simplicidad: Facil de mantener y de entender.
### Principios fundamentales de diseño.
No existe una serie de pasos, solo principios que sirven como guia.
- ***Particion y jerarquia*** : Divide el problema en pequeñas partes, estas partes son totalmente *independiente* entre si. A mayor cantidad de componentes aumenta el costo del particionado.
- ***Abstraccion*** : Describe el comportamiento externo sin dar detalles internos.
	- Funcional : especifica el comportamiento funcional de un modulo, un modulo es una funcion con entradas/salidas.
	- Datos : Los datos se tratan como objeto junto a sus operaciones, las operaciones solo pueden realizar modificaciones sobre este objeto, los detalles permanecen ocultos y solo sus operaciones son visibles.
- ***Modularidad*** : Provee la abstraccion en el software, mejora la claridad del diseño facilitando la implementacion.

### Modulos.
Es una unidad discreta e identificable. Para saber si un modulo soporta abstracciones bien definidas y soluciones/modificaciones, se utilizan los siguientes criterios :
- ***Acomplamiento*** : Captura la nocion de *depencia* entre los modulos, en un sistema no existe la indepencia (total) entre todos los modulos. Es deseable que los modulos sean independientes pero deben cooperar entre si. Obj : **bajo acoplamiento**.
	La complejidad de las interfaces de un modulo incrementa el acoplamiento.
	- Minimizar la cantidad de interfaces por modulo.
	- Minimizar la complejidad de cada interfaz.
- ***Cohesion***  : 


