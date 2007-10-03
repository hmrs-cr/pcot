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

/* ALTER TABLE Impresiones ADD COLUMN Copias INTEGER NOT NULL DEFAULT 1 AFTER Documento */
CREATE TABLE IF NOT EXISTS Impresiones(
Id             INTEGER NOT NULL auto_increment,
Maquina        VARCHAR(32) NOT NULL,
FactId         INTEGER NULL,
Fecha          DATE NOT NULL,
Hora           TIME NOT NULL,
Impresora      VARCHAR(64) NOT NULL,
Documento      VARCHAR(64) NOT NULL,
Copias         INTEGER NOT NULL DEFAULT 1,
Paginas        INTEGER NOT NULL,
Precio         FLOAT NOT NULL,

PRIMARY KEY (Id),
KEY PrintsByMaquina (Maquina),
KEY PrintsByFechaHora (Fecha DESC,Hora DESC),
KEY PrintsByFactId (FactId)
);

CREATE TABLE IF NOT EXISTS Productos(
Id             VARCHAR(16) NOT NULL,
Descripcion    VARCHAR(64) NOT NULL,
Precio         FLOAT NOT NULL,

PRIMARY KEY (Id),
KEY ProductosByDesc (Descripcion),
);

CREATE TABLE IF NOT EXISTS Facturas(
Id             INTEGER NOT NULL auto_increment,
Maquina        VARCHAR(32) NOT NULL,
Fecha          DATE NOT NULL,
Hora           TIME NOT NULL,

PRIMARY KEY (Id),
KEY FactsByMaquina (Maquina),
KEY FactsByFechaHora (Fecha DESC,Hora DESC),
);


/*
-- Consulta de facturas

SELECT TiempoUso, MontoCobrado FROM Tiempos WHERE FactId = :FactId
SELECT Impresora, (Copias * Paginas) AS TotalPaginas, Precio FROM Impresiones WHERE FactId = :FactId
SELECT Cantidad, Descripcion, Precio FROM Ventas WHERE FactId = :FactId



-- Consulta que devuelve todo en un solo dataset

-- Tiempos: --
SELECT
  1 AS Cantidad,
  (CONCAT(TIME_FORMAT(SEC_TO_TIME(TiempoUso), '%H:%i'), ' horas uso ', Maquina) AS Descripcion,
  MontoCobrado AS Precio
FROM Tiempos
WHERE FactId = :FactId


-- Impresiones: --
SELECT
  (Copias * Paginas) AS Cantidad,
  (CONCAT('Impreciones ', Impresora)) AS Descripcion,
  Precio
FROM Impreciones
WHERE FactId = :FactId

-- Ventas: --
SELECT Cantidad, Descripcion, Precio FROM Ventas WHERE FactId = :FactId


*/
COMMIT;