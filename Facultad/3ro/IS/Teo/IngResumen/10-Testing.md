# Testing

> **Desperfecto**: Comportamiento distinto al esperado.
> **Defecto:** Es lo que causa el desperfecto *(bug)*.

### Oraculo de test
 Para verificar la ocurrencia de un desperfecto en la ejecucion de un caso de test, necesitamos **conocer el comportamiento correcto** para este caso *(oraculo de test)*.
El oráculo es un **ente** que conoce el correcto comportamiento para todo el sistema. El oráculo especifica el valor esperado y sirve para verificar si lo obtenido pasó o no el test.
#### Casos de test.
Es un conjunto estructurado de **entradas de prueba**, **condiciones de ejecución** y **resultados esperados**, diseñado con la intención de ejercitar el software de una manera particular para revelar posibles defectos.

### Criterios de seleccion (Casos de test)
Especifica las condiciones que debe cumplir el conjunto de casos de test tal que la ejecucion satisfactoria de todos ellos implique la ausencia de defectos.

**Enfoques para diseñar casos de test**
- Caja negra (funcional).
- Caja blanca (estructural).
*(ambos son complementarios)*.
### Testing de caja negra
Entrada → Implementacion bajo test *(IUT)* → Salida.
> Los casos de test se seleccionan solo a partir de la especificacion, dado que no tenemos acceso al codigo.

Dado que el testing es demasiado costoso, existen metodos para la seleccion de caso de test.

- **Particionado por clase de equivalencia**:
	Dividir el espacio de **entrada** y el conjunto de datos de **salida** en clases de equivalencia.
	- Si el SW funciona para un caso de test en un clase, es muy probable que funcione de la misma manera para todos los elementos de la misma clase.
	- La especificacion requiere el mismo comportamiento en todos los elementos de una misma clase.
	- Clases **validas** e **invalidas**: se identifican entradas *validas* (comportamiento esperado) y entradas *invalidas* (errores)
	- Estrategias para seleccionar los casos:
		- _Método 1_: Crear casos de prueba que cubran tantas clases válidas como sea posible en una única ejecución
		- _Método 2_: Generar un caso de prueba por cada clase válida individual de cada parámetro
		- _Regla para Clases Inválidas_: En ambos métodos se exige **un caso de test separado para cada clase inválida**, evitando que un fallo en una entrada invalide la verificación de las demás

- **Analisis de valores limites**: 
	Los programas generalmente fallan sobre valores especiales, los cuales suelen encontrarse en los limites de las **clases de equivalencia**. Por ello estos test se basan en ellas, acercandose a ese valor limite tanto como el sistema lo permita.
	- Suele evaluarse: 
		- Valores en el limite.
		- Valores justo dentro del limite.
		- Valores justo fuera del limite.
		- Un valor normal intermedio.
		
- **Grafo de causa-efecto**:
	Ayuda a seleccionar las combinaciones como condiciones de entrada.
	- **Causa**: Distintas condiciones en la entrada que pueden ser True o False.
	- **Efecto**: Distintas condiciones de salida que pueden ser True o False.
	Se debe identificar cuales  **causas** pueden producir determinados **efectos**. Para ello se genera un grafo en donde causas y efectos son nodos y las aristas determinan la dependencia.
	Podemos tener aristas *positivas y negativas*. Existen nodos *and* y *or* para combinar la causalidad.

- **Testing de a pares**:
		Consiste en testear pares de valores de entradas, fijando todas las demas. Esto se repite al menos, hasta que todos los pares de valores se hayan testeado.

- **Testing basado en estados**:
		Un modelo de estados cuenta con 4 componentes:
	1. Conjunto de **estados**: estados logicos representando el impacto acumulativo del sistema.
	2. Conjunto de **transiciones**: cambios de estado en respuesta a algun evento.
	3. Conjunto de **eventos**: las entradas del sistema.
	4. Conjunto de **acciones**: salidas producidas en respuesta a los eventos.

### Testing de caja blanca
Se enfoca en el codigo, ejecuta las distintas estructuras del programa con el fin de descubrir errores.
> Los casos de test se derivan a partir del codigo *(testing estructural)*.

Criterios para el **testing estructural**:
- **Flujo de control**: Observa la cobertura del grafo.
- **Flujo de datos**: Observa la cobertura de la relacion *definicion-uso* en las variables.
- **Mutacion**: Observa diversos mutantes del programa original.

#### **Criterios basados en el flujo de control**: 
Considera al programa como un grafo de flujo de control. Los **nodos** representan **bloques de codigo**. Una **arista** *(i,j)* representa una posible transferencia de control del *nodo i al nodo j*.

Un **camino** es una secuencia desde el nodo inicial al nodo final.

Una sentencia en el grafo puede ser de tres tipos:
- **def**: representa la definicion de una variable.
- **uso-c**: cuando la variable se usa para computo.
- **uso-p**: cuando la variable se utiliza en un predicado para transferencia de control.

> El grafo se contruye de la siguiente forma.

- Por cada nodo i, def(i) es el conjunto de variables para el cual hay una definición en i.
- Por cada nodo i, c-use(i) es el conjunto de variables para el cual hay un uso-c.
- Para una arista (i,j), p-use(i,j) es el conjunto de variables para el cual hay un uso-p.

**Criterio de cobertura de sentencias**:
>*Sentencia*: todo lo que esta en una linea del editor de texto.

- Exigencia: Cada sentencia se ejecuta al menos una vez durante el testing. Es decir, el conjunto de caminos ejecutados durante el testing debe incluir a todos los nodos.
- Limitacion: Puede no requerir que una decision evalue a *False* en un if si no hay else.

**Criterio de cobertura de ramificaciones**:
	Cada arista debe ejecutarse al menos una vez en el testing. Es decir, cada decisión (no
	necesariamente cada condición, si es que hay múltiples) debe ejecutarse como verdadera y como falsa durante el testing. La cobertura de ramificaciones implica cobertura de sentencias.

**Criterio de cobertura de caminos**:
	Todos los posibles caminos del estado inicial al final deben ser ejecutados.
	Cobertura de caminos implica cobertura de ramificaciones.
	Problema: la cantidad de caminos puede ser infinita por loops.

**Criterio de cobertura de definicion**:
	El conjunto de caminos debe pasar por todos los nodos en donde se tenga un sentencia con *def* distinto de vacio.

---