BEGIN;

CREATE DATABASE IF NOT EXISTS pcot;

CREATE TABLE IF NOT EXISTS Tiempos (
Id             INTEGER NOT NULL auto_increment,
Maquina        VARCHAR(32) NOT NULL,
FactId         INTEGER NULL,
Fecha          DATE NOT NULL,
Hora           TIME NOT NULL,
TiempoUso      INTEGER NOT NULL,
MontoCobrado   FLOAT NOT NULL,

PRIMARY KEY (Id),
KEY TiemposByMaquina (Maquina),
KEY TiemposByFechaHora (Fecha DESC,Hora DESC),
KEY TiemposByFactId (FactId)
);

CREATE TABLE IF NOT EXISTS Ventas(
Id             INTEGER NOT NULL auto_increment,
Maquina        VARCHAR(32) NOT NULL,
FactId         INTEGER NULL,
Fecha          DATE NOT NULL,
Hora           TIME NOT NULL,
Cantidad       INTEGER NOT NULL,
Descripcion    VARCHAR(64) NULL,
Precio         FLOAT NOT NULL,

PRIMARY KEY (Id),
KEY VentasByMaquina (Maquina),
KEY VentasByFechaHora (Fecha DESC,Hora DESC),
KEY VentasByFactId (FactId)
);

COMMIT;