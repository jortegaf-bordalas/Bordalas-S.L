-- BORDALAS · Caso 5: Alquiler de bicicletas.

DROP DATABASE IF EXISTS alquiler_bicicletas;
CREATE DATABASE alquiler_bicicletas
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_spanish_ci;

USE alquiler_bicicletas;

CREATE TABLE estacion (
    id_estacion INT NOT NULL,
    nombre VARCHAR(60) NOT NULL,
    direccion VARCHAR(120) NOT NULL,
    capacidad INT NOT NULL,
    CONSTRAINT pk_estacion PRIMARY KEY (id_estacion),
    CONSTRAINT ck_estacion_capacidad CHECK (capacidad > 0)
) ENGINE=InnoDB;

CREATE TABLE bicicleta (
    codigo VARCHAR(12) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    precio_hora DECIMAL(6,2) NOT NULL,
    id_estacion INT NOT NULL,
    CONSTRAINT pk_bicicleta PRIMARY KEY (codigo),
    CONSTRAINT fk_bicicleta_estacion
        FOREIGN KEY (id_estacion) REFERENCES estacion(id_estacion),
    CONSTRAINT ck_bicicleta_tipo
        CHECK (tipo IN ('paseo', 'montaña', 'eléctrica')),
    CONSTRAINT ck_bicicleta_precio CHECK (precio_hora >= 0)
) ENGINE=InnoDB;

CREATE TABLE cliente (
    id_cliente INT NOT NULL,
    dni VARCHAR(12) NOT NULL,
    nombre VARCHAR(80) NOT NULL,
    correo VARCHAR(120) NOT NULL,
    CONSTRAINT pk_cliente PRIMARY KEY (id_cliente),
    CONSTRAINT uk_cliente_dni UNIQUE (dni)
) ENGINE=InnoDB;

CREATE TABLE alquiler (
    id_alquiler INT NOT NULL,
    id_cliente INT NOT NULL,
    codigo VARCHAR(12) NOT NULL,
    fecha DATETIME NOT NULL,
    horas TINYINT NOT NULL,
    CONSTRAINT pk_alquiler PRIMARY KEY (id_alquiler),
    CONSTRAINT fk_alquiler_cliente
        FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    CONSTRAINT fk_alquiler_bicicleta
        FOREIGN KEY (codigo) REFERENCES bicicleta(codigo),
    CONSTRAINT ck_alquiler_horas CHECK (horas BETWEEN 1 AND 24)
) ENGINE=InnoDB;
