## Metodologia de diseño estructurado.
Ve al software como una función de transformación que convierte una entrada dada en una salida esperada. Es una **metodología orientada a funciones** dado que su foco esta en la **transformacion de los datos** a medida que fluyen por el sistema y **no** en el diseño de los objetos o estados de los datos.
```
Obj: Proveer pautas para auxiliar al diseñador en el proceso de diseño. No brinda una secuencia de pasos mecanicos para realizar el diseño.
```
Pasos principales:
1. Refomurlar el problema como un DFD: A diferencia del DFD que se utilizaba para los requerimientos, en este se describe la solucion y como deben fluir los datos a traves de las transformaciones del sistema.
	- Identificar entradas/salidas, fuentes/sumideros.
	- Trabajar consistentemente:
		- Entrada → Salida.
		- Salida → Entrada.
	- No debe tener logica de control: loops/condiciones.
	- Ignorar funciones menores al principio y en sistemas complejos realizarlo de forma jerarquica.
2. Identificar entradas/salidas mas abstractas:
	- MAI: Datos que ya han sido leidos, validados, filtrados o convertidos pero que se siguen considerando entradas.
	- MAO: Datos que aun **no** han sido transformados para la presentacion o almacenamiento pero se consideran salida.
3. Primer nivel de factorizacion: 
	- Se crea el **Módulo Principal (Main)**, cuyo único rol es la **coordinación** (no realiza procesamiento duro).
	- Se especifica un módulo subordinado de **Entrada** por cada ítem de la MAI (encargado de conseguir y entregar la MAI al Main).
	- Se especifica un módulo subordinado **Transformador Central** por cada transformador central del DFD (reciben la MAI desde el Main y devuelven la MAO).
	- Se especifica un módulo subordinado de **Salida** por cada ítem de la MAO (consumen la MAO y la envían al exterior).
4. Factorizar los módulos de entrada, de salida, y transformadores (Refinamiento Top-down)
	Se toma cada módulo de entrada, salida y transformador como si fuera un "nuevo problema" y se repite la descomposición. Este proceso se repite iterativamente hasta llegar a **módulos atómicos**. Un sistema está completamente factorizado cuando el procesamiento real ocurre únicamente en las hojas (módulos atómicos) y la coordinación ocurre en los niveles superiores.
5. Mejorar la estructura (Heurísticas de diseño): El objetivo es obtener un bajo acoplamiento y una alta cohesion, por lo tanto la estructura obtenida puede modificarse mediante el uso de heuristicas de diseño si fuese necesario.		
```
La heurística de diseño es un conjunto de principios, métodos o reglas prácticas que guían la resolución de problemas, la generación de ideas o la evaluación de la usabilidad en un proyecto. No son leyes rígidas, sino atajos y criterios aplicables según el contexto
```
## Administracion de Riesgos.
Intenta minimizar las chances de que el proyecto pueda fallar y minimizar el impacto de la materializacion de los riesgos.
**Riesgo**: Cualquier condicion o evento de ocurrencia incierta que puede causar la falla del proyecto.

![[{1B76A436-19E7-463A-86E2-FBE7A5E46EC6}.png]]


-  **Evaluacion de Riesgos**. (*planeamiento*)
	- **Identificacion de riesgos**: Reconocer eventos potenciales de falla mediante listas de control o experiencias previas.
	- **Definicion de prioridades de los riesgos**: Enfocarse en areas de alto riesgo y/o mayor exposicion.
	- **Analisis de riesgos:** Para cada **riesgo** calcular su *RE* para poder concentrar los recursos en las areas de mayor exposicion.
		- Exposicion al riesgo (RE): $$\text{RE} = \text{probabilidad de ocurrencia} \cdot \text{impacto (o perdida)}$$
- **Control de Riesgos.** (*desarrollo*)
	- **Planeamiento y Resolución (Mitigación)**:
		- **Evitación**: Si es posible, se modifica el plan para eliminar el riesgo (ej. no usar tecnología no probada).
		- **Mitigación**: Diseñar e implementar pasos preventivos previos para reducir la probabilidad de ocurrencia o minimizar la pérdida. _Importante_: La mitigación involucra un **costo extra planificado**
	- **Seguimiento / Monitoreo**: Revisar periódicamente  si los riesgos cambiaron de estado o si se requieren nuevos planes de acción

