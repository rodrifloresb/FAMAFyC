**Input de la fase** : SRS.
**Output de la fase** : Vistas arquitectónica,  puntos sensitivos, etc.

*La arquitectura es el diseño de mas alto nivel* que  provee visión (Vista) de las partes del sistema y de las relaciones entre ellos.

En este momento se hacen las elecciones de tecnologías, servidores, etc. y se pueden evaluar propiedades como la ***confiabilidad o la eficiencia***.

```
Reuso : Una de las principales técnicas para incrementar la productividad. Consiste en componer el sistema con partes existentes, re-usadas y nuevas.
```

Para un **mismo sistema** puede haber **distintas vistas** arquitectonicas en donde se exponen distintas propiedades.

Una vista puede pertencer a algunos de los siguientes tipos : 
- Modulos :
	- Coleccion de unidades de codigo (Clases, paquetes, funciones, metodos, etc).
	- No representan entidades en ejecucion.
- Componentes y conectores ***(C&C)***.
	- Representa unidades en ejecucion.
	- Elementos computacionales o almacenamiento de datos (Objetos, procesos, etc).
	- Mecanismo de interaccion entre los componentes (pipes, sockets, protocolos, etc).
- Asignacion de recursos.
	- Representa la asignacion de recursos.
	- Hardware, sistemas de archivos, gente, etc.

### C&C.
Describe que componentes existen y como se conectan entre ellos en tiempo de ejecucion.

Tipos de componentes : 
![[Pasted image 20260915101553.png]]

Tipos de conectores : 
![[Pasted image 20260915101619.png]]

Diferentes **estilos arquitectonicos** para ***C&C*** :
- ***Pipe and Filter*** : realizan transformaciones de datos.
	- Componente : Filtro, son independientes y asincronicos.
	- Conector : Pipe (tubo), es un canal unidireccional.
- ***Datos compartidos*** : provee almacenamiento permanente confiable.
	- Componentes : repositorios de datos y usuarios de datos.
	- Conector : lectura/escritura.
	Dos variantes :
	- ***Pizarra*** : Al agregar/modificar datos, el repositorio informa a todos los usuarios.
	- ***Repositorio*** : Contrario al anterior, este es pasivo y no informa de manera activa los cambios a los usuarios.
- ***Cliente/Servidor*** :  La comunicacion siempre "arranca" por el cliente.
	- Componente : Clientes y servidores.
	- Conectores : Request/Reply. 
- ***publicar/subscribir*** : Cada vez que un evento es publicado se invoca a las componentes subscritptas.
	- Componente : Los que publican, los que se subscriben.
- ***Peer-to-Peer*** : Cada componente le puede pedir servicios a otro, un unico tipo de componente (el peer).
- ***Procesos que se comunican*** : Pasaje de mensajes entre procesos.

### Metodo ATAM.
Evalua las consecuencias de las decisiciones arquitectonicas en relacion de a los atributos de interes.
- Recolectar escenarios : interraciones del sistema, escenario de interes, escenarios excepcionales.
- Recolectar requerimientos : definir lo que se espera del sistema.
- Vistas arquitectonicas : Vistas del sistema que seran evaluadas.
- Analisis de cada atributo : Se analizan las vistas bajo distintos escenarios para cada atributo de interes.
- Puntos sensitivos y de compromiso :
	- Sensitivos : Cual es el impacto de un componente sobre un atributo. Los elementos de mayor impacto son los sensitivo.
	- Compromiso : Elementos que son puntos de sensibilidad para varios atributos.