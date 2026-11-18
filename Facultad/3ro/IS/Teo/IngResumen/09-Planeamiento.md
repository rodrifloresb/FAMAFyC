# Planeamiento

**Estimacion del esfuerzo:** Usualmente se mide en personas/mes y puede convertirse directamente en costos. Es clave para el planeamiento.
### Modelo COCOMO
Enfoque top-down, utiliza **tamaño** ajustado con algunos factores.

**Procedimiento**:
1. Obtener el **estimador inicial** *(E)* usando el tamaño. 
		$$E = a \cdot \text{tamaño}^b$$
		![[{01E47549-A6D3-4C6C-977E-3AC435873497}.png|255]]
		Un sistema **Organico** es relavitamente simple y desarrollo por equipos pequeños.
		Un sistema **Rigido** es mas ambicioso y novedoso.
		**Semi-rigido** es un intermedio de los dos anteriores.
2. Determinar un *conjunto de 15 factores* de multiplicacion representando distintos atributos.
	1. Software: Confiabilidad.
	2. Hardware: Limitacion en el porcentaje del uso de la CPU.
	3. Personal: Calificacion de los programadores.
	4. Proyecto: Uso de herramiento de desarrollo de software.
3. Ajustar el estimador de esfuerzo escalandolo segun el factor de multiplicacion final.
			$$\text{esfuerzo} = E \cdot \prod_{k=1}^{15} f_k$$ **Siendo Fk el factor de ajuste.**
4. Calcular el estimador de esfuerzo de cada fase principal.
	Para cada una de las 4 fases (Diseño del producto, Diseño detallado, Codificacion y test de unidad, Integracion y test) se estima el % del esfuerzo total basandose en la estimacion del tamaño del proyecto. Para esto existen 3 tablas, para **sistemas** : organicos, semi-rigidos y rigidos.

### Administracion de Riesgos
Intenta minimizar las chances de que el proyecto pueda fallar y minimizar el impacto de la materializacion de los riesgos.

**Riesgo**: Cualquier condicion o evento de ocurrencia incierta que puede causar la falla del proyecto.

- Administracion del riesgo.
	- Evaluacion de Riesgos.
		- Identificacion de riesgos: Reconocer los eventos que podrian causar fallas del proyecto.
		- Definicion de prioridades de los riesgos: Enfocarse en areas de alto riesgo
		- Exposicion al riesgo (RE): $$\text{RE} = \text{probabilidad de ocurrencia indeseada} \cdot \text{impacto (o perdida)}$$
		- Analisis de riesgos: Clasificar probabilidades de ocurrencias y su impacto.
	- Control de Riesgos.
		- Planeamiento de la administracion de riesgos: planear como mitigar las fallas.
		- Resolucion de riesgos: Pasos planificados para la mitigacion.
		- Seguimiento de riesgos: Controla que se este siguiendo el planeo.

---