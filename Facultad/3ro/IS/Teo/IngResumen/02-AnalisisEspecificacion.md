# Análisis y especificación de los requerimientos.

**Input de la fase** : Las ideas abstractas de alguien (cliente).
**Output de la fase** : Un documento preciso de lo que sera el sistema ***(SRS)***.

**SRS** : Establece las bases para el acuerdo entre el cliente/usuario y quien suministra el software. Provee también una referencia para la validación del producto final.
## Necesidades del usuario → Requerimientos del sistema.
El proceso no es lineal, es iterativo y en paralelo.

![[Pasted image 20260914191202.png|213]]

Estrategia : Descomponer el problema en pequeñas partes.
Durante el **análisis**  se usan : 
- ***Diagrama de flujo de datos (DFD)***.
	- Representa el flujo de datos a través del sistema. 
	- Captura la transformación de datos a medida que entran y salen de los transformadores.
	- Se enfoca que hacen los transformadores, no en como lo hacen.
	- En general se realiza el **diagrama de contexto**, luego el **DFD del sistema existente** y por ultimo el **Modelado del sistema propuesto** (Metodología de análisis estructurado).
- ***Diagrama de objetos/clases***. 
	- Definir clases junto a sus atributos y métodos.
	- Identificar relaciones entre las distintas clases.

Lo que se transporta del análisis a la especificación es el **conocimiento adquirido** sobre el sistema. 
### Características de una SRS
- **Correcta** : Cada parte representa una característica deseada por el cliente.
- **Completa** : Todas las características deseadas por el cliente están descriptas.
- **No ambigua** : Para cada parte existe un solo significado.
- **Consistente** : Ninguna parte contradice a otra.
- **Verificable** : Para cada parte existe una validación que garantiza que se cumple en el sistema final.
- **Rastreable** : Se debe poder rastrear el origen de cada parte.
- **Modificable** : Permite incorporar cambios fácilmente.
- **Ordenada en aspectos de importancia y estabilidad** : Definir un orden de prioridades en la construcción para reducir riesgos debido a cambios de requerimientos. 

Debe especificar requerimientos sobre : 
- **Funcionalidad**:
	- Especifica toda la funcionalidad que el sistema debe proveer.
	- Especifica salidas, entradas y las relaciones entre ellas.
	- Describe entradas validas, invalidas y el comportamiento del sistema.
- **Desempeño** :
	- Requerimientos Dinámicos : Tiempo de respuesta, tasa de transferencia, etc.
	- Requerimientos Estáticos : Cantidad de terminales, cantidad de usuarios, etc.
- **Diseño** : 
	- Estándares y compatibilidad con otros sistemas.
	- Limitaciones de hardware.
	- Tolerancia a fallos.
	- Seguridad, etc.
- **Interfaces externas** : 
	- Interacciones con gente, hardware, otro software.
	- Manual de usuario, formato de pantalla, etc.

**Alcance** : Contiene que cosas entran o no entran en el proyecto, prioridades, criterios de aceptación y limitantes presupuestarios.

**Casos de uso** : Especifica cada función provista por el sistema.

	Caso de uso #nro : << Nombre del CU >>
	Actor primario : << Nombre del AP >>
	Precondicion : << descripcion precondicion >>
	Escenario exitoso : 
		paso 1: 
		........
		paso n:
	Escenario excepcionales :
		excepcion 1:
		............
		excepcion n:

**Punto función** : Permite estimar el tamaño del software para poder determinar el costo y tiempo (esfuerzo)  que demandara.
- Punto función no ajustado ***(UFP)*** : Cuenta cada tipo de función diferenciando según si es compleja, promedio o simple.
	 Tipo de funciones :
	- Entradas externas.
	- Salidas externas.
	- Archivos lógicos internos.
	- Archivos de interfaz externa.
	- Transacciones externas.
	Wij representa los "pesos"/"puntos". Cij cantidad de funciones del tipo "i" con complejidad "j".
	![[Pasted image 20260914205150.png]]

- Factor de ajuste de complejidad ***(CAF)*** : Ajusta el UFP respecto a la complejidad del entorno. Se evalúan las siguientes características : 
	- comunicación de datos.
	- procesamiento distribuido.
	- objetivos de desempeño.
	- carga en la configuración de operación.
	- tasa de transacción.
	- ingreso de datos online.
	- eficiencia del usuario final.
	- actualización online.
	- complejidad del procesamiento lógico.
	- reusabilidad.
	- facilidad para la instalación.
	- facilidad para la operación.
	- múltiples sitios.
	- intención de facilitar cambios.
	Cada uno de estos items se evaluan desde 0 a 5 (Pi)
	![[Pasted image 20260914205930.png]]

	Un punto función es : ***CAF x UFP***

