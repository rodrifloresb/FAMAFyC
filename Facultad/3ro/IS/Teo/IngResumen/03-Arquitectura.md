# Arquitectura.

**Input de la fase** : SRS.
**Output de la fase** : Vistas arquitectónica,  puntos sensitivos, etc.

*La arquitectura es el diseño de mas alto nivel* que  provee visión de las partes del sistema y de las relaciones entre ellos.

En este momento se hacen las elecciones de tecnologías, servidores, etc. y se pueden evaluar propiedades como la ***confiabilidad o la eficiencia***.

```
Reuso : Una de las principales técnicas para incrementar la productividad. Consiste en componer el sistema con partes existentes, re-usadas y nuevas.
```

Para un **mismo sistema** puede haber **distintas vistas** arquitectónicas en donde se exponen distintas propiedades.

Una vista puede pertenecer a algunos de los siguientes tipos : 
- Módulos :
	- Colección de unidades de código (Clases, paquetes, funciones, métodos, etc).
	- No representan entidades en ejecución.
- Componentes y conectores ***(C&C)*** :
	- Representa unidades en ejecución.
	- Elementos computacionales o almacenamiento de datos (Objetos, procesos, etc).
	- Mecanismo de interacción entre los componentes (pipes, sockets, protocolos, etc).
- Asignación de recursos :
	- Representa la asignación de recursos.
	- Hardware, sistemas de archivos, gente, etc.

### C&C.
Describe que componentes existen y como se conectan entre ellos en tiempo de ejecución.

Tipos de componentes : 
![[Pasted image 20260915101553.png|388]]

Tipos de conectores : 
![[Pasted image 20260915101619.png|383]]

Diferentes **estilos arquitectónicos** para ***C&C*** :
Un estilo arquitectónico define una familia de arquitecturas que satisface las restricciones de ese estilo.

- ***Pipe and Filter*** : realizan transformaciones de datos.
	- Componente : Filtro, son independientes y asincronicos.
	- Conector : Pipe (tubo), es un canal unidireccional.
- ***Datos compartidos*** : provee almacenamiento permanente confiable.
	- Componentes : repositorios de datos y usuarios de datos.
	- Conector : lectura/escritura.
	Dos variantes :
	- ***Pizarra*** : Al agregar/modificar datos, el repositorio informa a todos los usuarios.
	- ***Repositorio*** : Contrario al anterior, este es pasivo y no informa de manera activa los cambios a los usuarios.
- ***Cliente/Servidor*** :  La comunicación siempre "arranca" por el cliente.
	- Componente : Clientes y servidores.
	- Conectores : Request/Reply. 
- ***publicar/subscribir*** : Cada vez que un evento es publicado se invoca a las componentes subscritptas.
	- Componente : Los que publican, los que se subscriben.
- ***Peer-to-Peer*** : Cada componente le puede pedir servicios a otro, un unico tipo de componente (el peer).
- ***Procesos que se comunican*** : Pasaje de mensajes entre procesos.

### Método ATAM.
Evalúa las consecuencias de las decisiones arquitectónicas en relación de a los atributos de interés.
- Recolectar escenarios : interraciones del sistema, escenario de interés, escenarios excepcionales.
- Recolectar requerimientos : definir lo que se espera del sistema.
- Vistas arquitectonicas : Vistas del sistema que seran evaluadas.
- Analisis de cada atributo : Se analizan las vistas bajo distintos escenarios para cada atributo de interes.
- Puntos sensitivos y de compromiso :
	- Sensitivos : Cual es el impacto de un componente sobre un atributo. Los elementos de mayor impacto son los sensitivo.
	- Compromiso : Elementos que son puntos de sensibilidad para varios atributos.