# Modelo del proceso

Que es? Es la especificación de un modelo general, en el cual usualmente se hace uso de un conjunto de etapas.

- **Cascada**:
	- Características
		- Una fase comienza solo al finalizar la anterior.
		- Una fase debe producir una salida.
		- Cada una de las fases se encargan de distintas incumbencias.
		- Usualmente no hay feedback entre las fases.
	- Fases
		- Análisis de requerimientos.
		- Diseño de alto nivel.
		- Diseño detallado.
		- Codificación.
		- Testing.
		- Instalación.
	- Ventajas
		- las distintas fases puede realizarse de manera independiente.
		- Fácil de administrar.
		- Fronteras bien definidas entre cada fase.
	- Desventajas
		- Riesgo "todo o nada".
		- No permite cambios.
	- Uso
		- Proyectos donde los requerimientos son bien comprendidos y las decisiones sobre la tecnología son tempranas.

- **Prototipado**:
	- Características
		- Al momento de especificar los requerimientos se construye un prototipo que permite obtener un mejor feedback del cliente y asi comprender de mejor manera los requerimientos.
		- El prototipo solo incluye características que necesitan una mejor comprensión.
		- El prototipo debe descartarse.
	- Fases
		- La etapa de análisis de requerimientos es reemplazada por una "mini-cascada".
		- Diseño.
		- Codificación.
		- Testing.
	- Ventajas
		- La experiencia de construir el prototipo ayuda al desarrollo principal.
		- Reduce el riesgo.
		- Mayor estabilidad en los requerimientos.
	- Desventajas
		- Potencial impacto en costo y/o tiempo.
		- No permite cambios tardios.
	- Uso
		- Cuando los requerimientos son difíciles de determinar.
		- Cuando las interfaces con el usuario son muy importantes.

- **Iterativo**.
	- Características
		- Desarrollo y entrega del SW incremental.
		- Facilidad para testear.
		- Se lo puede ver como una "secuencia de cascadas".
		- Se crea una **lista de control del proyecto (LCP)** que contiene de forma ordenada las tareas a realizar para la implementacion final.
		- El **LCP** guia los pasos de iteracion y lleva las tareas a realizar.
	- Ventajas
		- No hay riesgo "todo o nada".
		- Pagos y entregas incrementales.
		- Feedback para mejorar el desarrollo.
		- Acepta cambios.
	- Desventajas
		- El costo total suele ser mayor.
		- La arquitectura y el diseño se ven perjudicados.
	- Aplicacion
		- Cuando el tiempo de respuesta es importante.
		- Cuando no se puede tomar el riesgo de proyectos largos.
		- Cuando no se conocen todos los requerimientos.


- **Timeboxing**.
	- Caracteristicas
		- Cada iteracion es una "mini-cascada".
		- Fija la duracion de las iteraciones, divide la iteracion en partes iguales y usa pipelining para ejecutar iteraciones en paralelo.
		- **Pipelining**: Ejecucion solapada en paralelo mediante equipos de trabajo dedicados y especializados por cada etapa.
	- Fases
		- Los time boxes tienen la misma duracion y cada uno se divide en etapas fijas.
		- Cada etapa realiza una tarea bien definida y puede desarrollarse de forma independiente.
		- Hay una equipo dedicado a cada etapa.
	- Ventajas
		- Todas las del iterativo.
		- Menor tiempo de entrega.
		- Ejecucion del proyecto distribuida.
	- Desventajas
		- Grandes equipos de trabajo.
		- Adm. del proyecto mucho mas compleja.
	- Aplicacion
		- Cuando los tiempos de entrega cortos son muy importantes.

---