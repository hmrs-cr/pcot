BEGIN;

CREATE DATABASE IF NOT EXISTS pcot;

/*
  ALTER TABLE Tiempos ADD COLUMN TarifaName VARCHAR(32) NOT NULL DEFAULT '' AFTER Maquina
  ALTER TABLE Tiempos ADD COLUMN TarifaCurSymb VARCHAR(8) NOT NULL DEFAULT '' AFTER TarifaName
  ALTER TABLE Tiempos ADD COLUMN Caja VARCHAR(64) NOT NULL After Maquina
  ALTER TABLE Tiempos ADD COLUMN CajeroId INTEGER NOT NULL DEFAULT 1 AFTER Id
*/
CREATE TABLE IF NOT EXISTS Tiempos (
Id             INTEGER NOT NULL auto_increment,
CajeroId       INTEGER NOT NULL DEFAULT 1,
Maquina        VARCHAR(64) NOT NULL,
Caja           VARCHAR(64) NOT NULL,
TarifaName     VARCHAR(32) NOT NULL DEFAULT '',
TarifaCurSymb  VARCHAR(8) NOT NULL DEFAULT '',
FactId         INTEGER NULL,
Fecha          DATE NOT NULL,
Hora           TIME NOT NULL,
TiempoUso      INTEGER NOT NULL,
MontoCobrado   FLOAT NOT NULL,

PRIMARY KEY (Id),
KEY TiemposByMaquina (Maquina),
KEY TiemposByFechaHora (Fecha DESC,Hora DESC),
KEY TiemposByFactId (FactId)
) CHARACTER SET latin2;

/*
  ALTER TABLE Ventas ADD COLUMN CajeroIdOrg    INTEGER NOT NULL DEFAULT 0 AFTER CajeroId
  ALTER TABLE Ventas ADD COLUMN Codigo         VARCHAR(16) NOT NULL DEFAULT '' AFTER Cantidad
*/
CREATE TABLE IF NOT EXISTS Ventas(
Id             INTEGER NOT NULL auto_increment,
CajeroId       INTEGER NOT NULL DEFAULT 1,
CajeroIdOrg    INTEGER NOT NULL DEFAULT 0,
Maquina        VARCHAR(64) NOT NULL,
Caja           VARCHAR(64) NOT NULL,
TarifaName     VARCHAR(32) NOT NULL DEFAULT '',
TarifaCurSymb  VARCHAR(8) NOT NULL DEFAULT '',
FactId         INTEGER NULL,
Fecha          DATE NOT NULL,
Hora           TIME NOT NULL,
Cantidad       INTEGER NOT NULL,
Codigo         VARCHAR(16) NOT NULL DEFAULT '',
Descripcion    VARCHAR(64) NULL,
Precio         FLOAT NOT NULL,

PRIMARY KEY (Id),
KEY VentasByMaquina (Maquina),
KEY VentasByFechaHora (Fecha DESC,Hora DESC),
KEY VentasByFactId (FactId)
) CHARACTER SET latin2;

/*
  ALTER TABLE Impresiones ADD COLUMN TarifaName VARCHAR(32) NOT NULL DEFAULT '' AFTER Maquina
  ALTER TABLE Impresiones ADD COLUMN TarifaCurSymb VARCHAR(8) NOT NULL DEFAULT '' AFTER TarifaName
  ALTER TABLE Impresiones ADD COLUMN Caja VARCHAR(64) NOT NULL After Maquina
*/
CREATE TABLE IF NOT EXISTS Impresiones(
Id             INTEGER NOT NULL auto_increment,
CajeroId       INTEGER NOT NULL DEFAULT 1,
Maquina        VARCHAR(64) NOT NULL,
Caja           VARCHAR(64) NOT NULL,
TarifaName     VARCHAR(32) NOT NULL DEFAULT '',
TarifaCurSymb  VARCHAR(8) NOT NULL DEFAULT '',
FactId         INTEGER NULL,
Fecha          DATE NOT NULL,
Hora           TIME NOT NULL,
Impresora      VARCHAR(64) NOT NULL,
Documento      VARCHAR(64) NOT NULL,
Color          ENUM('N','Y') NOT NULL DEFAULT 'Y',
Copias         INTEGER NOT NULL DEFAULT 1,
Paginas        INTEGER NOT NULL,
Precio         FLOAT NOT NULL,

PRIMARY KEY (Id),
KEY PrintsByMaquina (Maquina),
KEY PrintsByFechaHora (Fecha DESC,Hora DESC),
KEY PrintsByFactId (FactId)
) CHARACTER SET latin2;


/*
  ALTER TABLE Facturas ADD COLUMN TarifaName VARCHAR(32) NOT NULL DEFAULT '' AFTER Maquina
  ALTER TABLE Facturas ADD COLUMN TarifaCurSymb VARCHAR(8) NOT NULL DEFAULT '' AFTER TarifaName
  ALTER TABLE Facturas ADD COLUMN Caja VARCHAR(64) NOT NULL After Maquina  
*/
CREATE TABLE IF NOT EXISTS Facturas(
Id             INTEGER NOT NULL auto_increment,
CajeroId       INTEGER NOT NULL DEFAULT 1,
Maquina        VARCHAR(64) NOT NULL,
Caja           VARCHAR(64) NOT NULL,
TarifaName     VARCHAR(32) NOT NULL DEFAULT '',
TarifaCurSymb  VARCHAR(8) NOT NULL DEFAULT '',
Fecha          DATE NOT NULL,
Hora           TIME NOT NULL,
Efectivo       FLOAT NOT NULL DEFAULT 0,

PRIMARY KEY (Id),
KEY FactsByMaquina (Maquina),
KEY FactsByFechaHora (Fecha DESC,Hora DESC)
) CHARACTER SET latin2;

CREATE TABLE IF NOT EXISTS Productos(
Id             VARCHAR(16) NOT NULL,
Descripcion    VARCHAR(64) NOT NULL,
Existencia     INTEGER NOT NULL DEFAULT 1,

PRIMARY KEY (Id),
KEY ProdsByDesc (Descripcion)
) CHARACTER SET latin2;

CREATE TABLE IF NOT EXISTS VentasTmp(
Id             INTEGER NOT NULL auto_increment,
Maquina        VARCHAR(64) NOT NULL,
CajeroId       INTEGER NOT NULL DEFAULT 1,
ProdId         VARCHAR(16) NOT NULL DEFAULT '',
Cantidad       INTEGER NOT NULL DEFAULT 1,
Descripcion    VARCHAR(64) NOT NULL,
Precios        VARCHAR(256),
Precio         FLOAT NOT NULL DEFAULT 0,

PRIMARY KEY (Id),
KEY VentasTmpByMaquina (Maquina)
) CHARACTER SET latin2;

CREATE TABLE IF NOT EXISTS ImpresionesTmp(
Id             INTEGER NOT NULL auto_increment,
Maquina        VARCHAR(64) NOT NULL,
CajeroId       INTEGER NOT NULL DEFAULT 1,
PrintId        INTEGER NOT NULL DEFAULT 0,
Fecha          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
Impresora      VARCHAR(128) NOT NULL DEFAULT '',
Documento      VARCHAR(128) NOT NULL DEFAULT '',
Color          ENUM('N','Y') NOT NULL DEFAULT 'Y',
Copias         INTEGER NOT NULL DEFAULT 1,
Paginas        INTEGER NOT NULL DEFAULT 0,
Precio         FLOAT NOT NULL DEFAULT 0,

PRIMARY KEY (Id),
KEY ImpresionesTmpByMaquina (Maquina)
) CHARACTER SET latin2;

CREATE TABLE IF NOT EXISTS TimeCanceled(
Id             INTEGER NOT NULL auto_increment,
Fecha          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
CajeroId       INTEGER NOT NULL DEFAULT 1,
Maquina        VARCHAR(64) NOT NULL,
Razon          VARCHAR(256) NOT NULL,
TiempoUso      INTEGER NOT NULL,

PRIMARY KEY (Id),
KEY TimeCanceledByCajeroId (CajeroId),
KEY TimeCanceledByMaquina (Maquina)
) CHARACTER SET latin2;

CREATE TABLE IF NOT EXISTS RegisteredServers(
ServName         VARCHAR(64) NOT NULL,
Port             INTEGER NOT NULL,
Running          ENUM('N','Y') NOT NULL DEFAULT 'N',
Fecha            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

PRIMARY KEY (ServName)
) CHARACTER SET latin2;

CREATE TABLE IF NOT EXISTS Users(
Id             INTEGER NOT NULL auto_increment,
Name           VARCHAR(32) NOT NULL UNIQUE,
CompleteName   VARCHAR(64) NOT NULL DEFAULT '',
Pass           VARCHAR(32) NOT NULL DEFAULT '',
LastLog        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
Perms          TEXT NOT NULL DEFAULT '',

PRIMARY KEY (Id)
) CHARACTER SET latin2;
/* Usuario root */
INSERT INTO Users (Id, Name) VALUES(1, 'Admin');



CREATE TABLE IF NOT EXISTS Monedas(
Id             INTEGER NOT NULL auto_increment,
Nombre         VARCHAR(32) NOT NULL DEFAULT '',
Simbolo        VARCHAR(8) NOT NULL DEFAULT '',

PRIMARY KEY (Id)
) CHARACTER SET latin2;
INSERT INTO Monedas VALUES(1, 'Colón', '¢');
INSERT INTO Monedas VALUES(2, 'Dolar', '$');

CREATE TABLE IF NOT EXISTS Tarifas(
Id                  INTEGER NOT NULL auto_increment,
MonedaId            INTEGER,
Name                VARCHAR(32) NOT NULL DEFAULT '',
MontoXHora          FLOAT NOT NULL DEFAULT 0,
MontoImprecionColor FLOAT NOT NULL DEFAULT 0,
MontoImprecionBN    FLOAT NOT NULL DEFAULT 0,
Redondeo            VARCHAR(512),

PRIMARY KEY (Id)
) CHARACTER SET latin2;
INSERT INTO Tarifas VALUES (1, 1, 'Tarifa Colones', 400, 100, 30, 'Y', 'N', '1-16=100;17-31=200;32-46=300;47-62=400;63-78=500');
INSERT INTO Tarifas VALUES (2, 2, 'Tarifa Dolares', 1, 0.5, 0.1, 'Y', 'N', '1-16=0.25;17-31=0.5;32-46=0.75;47-62=1;63-78=1.25');

CREATE TABLE IF NOT EXISTS PreciosProductos(
Id             INTEGER NOT NULL auto_increment,
ProdId         VARCHAR(16) NOT NULL,
TarifaId       INTEGER NOT NULL,
Precio         FLOAT NOT NULL DEFAULT 0,

PRIMARY KEY (Id)
) CHARACTER SET latin2;

CREATE TABLE IF NOT EXISTS ProductosByUser(
Id             INTEGER NOT NULL auto_increment,
ProdId         VARCHAR(16) NOT NULL,
UserId         INTEGER NOT NULL,
Existencia     INTEGER,

PRIMARY KEY (Id,UserId)
) CHARACTER SET latin2;


CREATE TABLE IF NOT EXISTS CajaMov(
Id             INTEGER NOT NULL auto_increment,
Fecha          DATE NOT NULL,
Hora           TIME NOT NULL,
UserId         INTEGER NOT NULL,
Caja           VARCHAR(64) NOT NULL,
TipoMov        ENUM ('Close', 'Open') NOT NULL DEFAULT 'Close',

PRIMARY KEY (Id),
KEY (Caja)
) CHARACTER SET latin2;


CREATE TABLE IF NOT EXISTS CajaMovMontos(
Id             INTEGER NOT NULL auto_increment,
CajaMovId      INTEGER NOT NULL,
CurSymb        VARCHAR(8) NOT NULL DEFAULT '',
Monto          FLOAT NOT NULL DEFAULT 0,

PRIMARY KEY (Id),
KEY (CajaMovId)
) CHARACTER SET latin2;

CREATE TABLE IF NOT EXISTS CajaCierreMontos(
Id              INTEGER NOT NULL auto_increment,
CajaCierreId    INTEGER NOT NULL,
CurSymb         VARCHAR(8) NOT NULL DEFAULT '',
MontoApertura   FLOAT NOT NULL DEFAULT 0,
MontoEgresos    FLOAT NOT NULL DEFAULT 0,
MontoRegistrado FLOAT NOT NULL DEFAULT 0,

PRIMARY KEY (Id),
KEY (CajaCierreId)
) CHARACTER SET latin2;


CREATE TABLE IF NOT EXISTS Egresos(
Id              INTEGER NOT NULL auto_increment,
Fecha           DATE NOT NULL,
Hora            TIME NOT NULL,
UserId          INTEGER NOT NULL,
CurSymb         VARCHAR(8) NOT NULL DEFAULT '',
Concepto        VARCHAR(64) NOT NULL,
RecibidoPor     VARCHAR(64) NOT NULL,
Caja            VARCHAR(64) NOT NULL,
Monto           Float NOT NULL DEFAULT 0,

PRIMARY KEY (Id),
KEY (UserId),
KEY (CurSymb),
KEY (Caja)
) CHARACTER SET latin2;

CREATE TABLE IF NOT EXISTS CierreGeneral(
Id              INTEGER NOT NULL auto_increment,
Fecha           DATE NOT NULL,
Hora            TIME NOT NULL,
UserId          INTEGER NOT NULL,
Caja            VARCHAR(64) NOT NULL,

PRIMARY KEY (Id),
KEY (UserId)
) CHARACTER SET latin2;


CREATE TABLE IF NOT EXISTS CierreGeneralMontos(
Id              INTEGER NOT NULL auto_increment,
CierreId        INTEGER NOT NULL,
CurSymb         VARCHAR(8) NOT NULL DEFAULT '',
MontoApertura   FLOAT NOT NULL DEFAULT 0,
MontoEgresos    FLOAT NOT NULL DEFAULT 0,
MontoRegistrado FLOAT NOT NULL DEFAULT 0,
MontoCierre     FLOAT NOT NULL DEFAULT 0,

PRIMARY KEY (Id)
) CHARACTER SET latin2;

CREATE TABLE IF NOT EXISTS Opciones(
KeyName           VARCHAR(32) NOT NULL,
KeyValue          TEXT,

PRIMARY KEY (KeyName)
) CHARACTER SET latin2;
INSERT INTO Opciones VALUES('AnularTiempoMotivos', '"Sin conexión a Internet","Se fue la correinte eléctrica","Máquina congelada","Cliente insatisfecho"');

COMMIT;
