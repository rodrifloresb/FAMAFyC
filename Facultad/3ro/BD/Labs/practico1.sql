    -- ejercicio a
    CREATE TABLE cliente (
        id INT PRIMARY KEY AUTO_INCREMENT,
        nombre VARCHAR(50) NOT NULL,
        apellido VARCHAR(50) NOT NULL,
        email VARCHAR(255) UNIQUE NOT NULL,
        password VARCHAR(255) NOT NULL,
        nacimiento DATE,
        sexo CHAR(1),
        telefono VARCHAR(20),
        subscripcion ENUM('basico','estandar','premium') NOT NULL
    );
    
    CREATE TABLE empleado (
        id INT PRIMARY KEY AUTO_INCREMENT,
        nombre VARCHAR(50) NOT NULL,
        apellido VARCHAR(50) NOT NULL,
        email VARCHAR(255) NOT NULL,
        password VARCHAR(255) NOT NULL,
        telefono_trabajo VARCHAR(20) NOT NULL,
        telefono_personal VARCHAR(20),
        admin_usuario_cliente BOOLEAN,
        admin_usuario_empleado BOOLEAN,
        admin_carga_productos BOOLEAN
    );

    -- ejercicio b

    CREATE TABLE pelicula (
        id INT PRIMARY KEY AUTO_INCREMENT,
        titulo VARCHAR(255) NOT NULL,
        descripcion VARCHAR (255) NOT NULL,
        duracion INT NOT NULL,
        lanzamiento DATE NOT NULL,
        productora VARCHAR(100) NOT NULL
    );

    CREATE TABLE genero (
        id INT PRIMARY KEY AUTO_INCREMENT,
        nombre VARCHAR(50) NOT NULL
    );  

    CREATE TABLE pelicula_genero (
        pelicula_id INT,
        genero_id INT,
        PRIMARY KEY (pelicula_id, genero_id),
        FOREIGN KEY (pelicula_id) REFERENCES pelicula(id),
        FOREIGN KEY (genero_id) REFERENCES genero(id)
    );

    CREATE TABLE actor (
        id INT PRIMARY KEY AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL
    );

    CREATE TABLE pelicula_actores_primarios (
        pelicula_id INT,
        actor_id INT,
        PRIMARY KEY (pelicula_id, actor_id),
        FOREIGN KEY (pelicula_id) REFERENCES pelicula(id),
        FOREIGN KEY (actor_id) REFERENCES actor(id)
    );

    CREATE TABLE pelicula_actores_secundarios (
        pelicula_id INT,
        actor_id INT,
        PRIMARY KEY (pelicula_id, actor_id),
        FOREIGN KEY (pelicula_id) REFERENCES pelicula(id),
        FOREIGN KEY (actor_id) REFERENCES actor(id)
    );

    CREATE TABLE director (
        id INT PRIMARY KEY AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL
    );

    CREATE TABLE pelicula_director (
        pelicula_id INT,
        director_id INT,
        PRIMARY KEY (pelicula_id, director_id),
        FOREIGN KEY (pelicula_id) REFERENCES pelicula(id),
        FOREIGN KEY (director_id) REFERENCES director(id)
    );

    CREATE TABLE subtitulo (
        id INT PRIMARY KEY AUTO_INCREMENT,
        idioma VARCHAR(50)
    );

    CREATE TABLE pelicula_subtitulo (
        pelicula_id INT,
        subtitulo_id INT,
        PRIMARY KEY (pelicula_id, subtitulo_id),
        FOREIGN KEY (pelicula_id) REFERENCES pelicula(id),
        FOREIGN KEY (subtitulo_id) REFERENCES subtitulo(id)
    );
