# Diseño.

**Input de la fase** : SRS, Descripción de las vistas arquitectónicas.
**Output de la fase** : Diseño que se utilizara para implementar el sistema.

¿Que es? Es el desplazamiento del ***dominio del problema al dominio de la solución***.

Objetivo : encontrar el mejor diseño posible.
**Criterios de evaluacion** : usualmente subjetivos y no cuantificables.
- Corrección : Es factible dada las restricciones y  todos los requerimientos están contemplados en el diseño.
- Eficiencia : Uso apropiado de los recursos.
- Simplicidad: Fácil de mantener y de entender.
### Principios fundamentales de diseño.
No existe una serie de pasos, solo principios que sirven como guía.
- ***Partición y jerarquía*** : Divide el problema en pequeñas partes, se intenta mantener la mayor *independencia* entre si. A mayor cantidad de componentes aumenta el costo del particionado.
- ***Abstracción*** : Describe el comportamiento externo sin dar detalles internos.
	- Funcional : especifica el comportamiento funcional de un modulo, un modulo es una función con entradas/salidas.
	- Datos : Los datos se tratan como objeto junto a sus operaciones, las operaciones solo pueden realizar modificaciones sobre este objeto, los detalles permanecen ocultos y solo sus operaciones son visibles.
- ***Modularidad*** : Provee la abstracción en el software, mejora la claridad del diseño facilitando la implementacion.

## Módulos (Funcional).
Es una unidad discreta e identificable. Para saber si un modulo soporta abstracciones bien definidas y soluciones/modificaciones, se utilizan los siguientes criterios :
- ***Acoplamiento*** (inter-modular) : Captura la noción de *dependencia* entre los módulos, Es deseable que los módulos sean independientes pero también deben cooperar entre si. Obj : **bajo acoplamiento**. ↓

	La complejidad de las **interfaces/conexiones** de un modulo incrementa el acoplamiento ↑. 
	- Minimizar la cantidad de interfaces por modulo. ↓
	- Minimizar la complejidad de cada interfaz. ↓

	También depende del **tipo** de flujo de **información**.
	- Control : Las acciones de los módulos dependen de la información. ↑
	- Datos : Los módulos se ven como funciones de entrada/salida.  ↓

- ***Cohesión*** (intra-modular) : Representa cuan fuertemente se vinculan los elementos de un modulo. Hay distintos niveles, desde el nivel "mas débil" al "mas fuerte" :
	- Casual : La relación entre los elementos no tiene significado.
	- Lógica : Realizan funciones dentro de la misma clase lógica.
	- Temporal : Se relacionan en el tiempo y se ejecutan juntos.
	- Procedural : Pertenecen a un mismo proceso computacional.
	- Comunicacional : Los elementos operan sobre los mismo datos.
	- Secuencial : Están juntos porque el output de uno corresponde al input del otro.
	- Funcional : Todos se relación para llevar a cabo una sola función.


### Diagrama de estructura.
Notación gráfica en donde se representan módulos y sus interconexiones.

La **invocación** se representa con una flecha : **A → B**  indicando los datos que se envían/reciben.

Existen distintos tipos de módulos :
- De entrada.
- De salida.
- Transformador.
- Coordinador.
- Compuesto.

Las iteraciones y decisiones también pueden indicarse :
![[Pasted image 20260915215051.png|394]]

### Metodología de diseño estructurado *(SDM)* :
Ve al software como una función de transformación que convierte una entrada dada en una salida esperada. Es una metodología orientada a funciones.

```
Obj : Especificar módulos de funciones y sus conexiones siguiendo una estructura jerárquica con bajo acoplamiento y alta cohesión.
```

1. Re-formular el problema con un DFD.
	Este DFD provee una visión de alto nivel del sistema.
2. Identificar las entradas y salidas mas abstractas.
	Entradas mas abstractas ***(MAI)***.
	Salidas mas abstractas ***(MAO)***.
3. Realizar el primer nivel de factorizacion.
	Especificar los distintos módulos
4. Factorizar los módulos de entrada, de salida, y transformadores.
5. Mejorar la estructura.

### Métricas.
Proveen una evaluación cuantitativa del diseño.
- Tamaño : Cantidad de módulos mas el tamaño estimado de cada uno.
- Complejidad.
- De red : Se enfoca en la estructura del diagrama de estructuras.
- De estabilidad : Captura el impacto de los cambios en el diseño.
- Flujo de la información : Se usa el promedio de la complejidad de los módulos y su desviación estándar para identificar los módulos complejos y los propensos a errores.

## Orientación a objetos (Datos).
Define las clases del sistema y las relaciones entre ellas, teniendo como propiedad básica el ***encapsulamiento***.

- **Analisis OO (AOO)** : Representan un concepto del problema.
- **Diseño OO (DOO)** : Se centra en comportamientos dinámicos del sistema.
	- Objetos de interfaces.
	- Objetos de aplicaciones.
	- Objetos de utilidad.

Características de los objetos :
- Encapsulamiento.
- Estado persistente.
- Cada objeto es identificable.
- operaciones/métodos del tipo público, privado o protegido.

**Relaciones entre objetos** : 
- Asociación : un objeto interactua con otro.
- Agregación : Sus ciclos de vida no están relacionados.
- Composición : El ciclo de vida de ambos objetos están muy relacionados.
- Herencia : Permite implementar una nueva clase basándose en una ya existente.
	- Estricta : una subclase toma todas las características y solo agrega nuevas características.
	- No estricta : la subclase re-define algunas características.

**Concepto de diseño** : Especificar clases del sistema a construir evaluando :
- ***Acoplamiento***
	- Por interacción : métodos de una clase invocan métodos de otra clase. ↑
	- De componentes : Si una clase tiene "variables" de otra clase. ↑
	- Herencia : Una es subclase de la otra. ↑
- ***Cohesión***
	- De método : Cada método implementa una única función. ↑
	- De clase : Un único concepto con todos sus elementos ↑, múltiples conceptos ↓.
	- De herencia : Generalización-Especialización ↑ , Reuso.
- ***Principios SOLID***
	- Responsabilidad Única : Un clase tiene un solo trabajo.
	- Abierto-Cerrado : Abiertas para extenderlas y cerradas para modificarlas. 
	- Sustitución de Liskov :Un programa que utiliza un objeto O con clase C debería permanecer inalterado si O se reemplaza por cualquier objeto de una subclase de C.
	- Segregación de interfaces : Deben ser especificas y enfocarse en los requerimientos de los clientes.
	- Inversión de dependencia : Deben depender de las abstracciones/interfaces y no de implementaciones concretas.

#### Técnica de modelado de objetos (OMT) :

1. Producir diagrama de clases.
2. Producir el modelo dinámico y usarlo para definir operaciones de las clases.
3. Producir el modelo funcional y usarlo para definir operaciones de las clases.
4. Identificar las clases internas y sus operaciones.
5. Optimizar y empaquetar.

**Métricas** 
- Métodos pesados por clases (WMC).
- Profundidad del árbol de herencia (DIT).
- Cantidad de hijos (NOC).
- Acoplamiento entre clases (CBC).
- Respuesta para una clase (RFC).