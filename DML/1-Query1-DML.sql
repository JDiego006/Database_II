

/* 
	Lenguaje de Manipulacion de Datos (DML)
*/

USE Turismo_JDCC;
GO

-- Insertar Datos tabla JDCC.Pais
SELECT * FROM JDCC.Pais
INSERT INTO JDCC.Pais 
SELECT 
	nombrepais,
	codigoiso as codigoiso,
	getdate() as Fecha_Registro
FROM TURISMO_JLLB.JLLB.pais

-- CARGAR DATOS A LA TABLA NACIONALIDAD
SELECT * FROM JDCC.Nacionalidad;
SELECT * FROM TURISMOPERU_JLLB.JLLB.nacionalidad;

INSERT INTO JDCC.Nacionalidad
SELECT 
	id_pais as [ID_Pais],
	nombrenacionalidad as [Nombre_Nacionalidad],
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.Nacionalidad;


-- CARGAR DATOS TABLA REGION (DEPARTAMENTOS)
SELECT * FROM JDCC.Region;
SELECT * FROM TURISMOPERU_JLLB.JLLB.region;

INSERT INTO JDCC.Region
SELECT 
	nombreregion as [Nombre_Region],
	codigo_ubigeo as [Codigo_Ubigeo],
	id_pais as [ID_Pais],
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.region;

-- CARGAR DATOS TABLA SUBREGION (PROVINCIAS)
SELECT * FROM JDCC.SubRegion;
SELECT * FROM TURISMOPERU_JLLB.JLLB.subregion;

INSERT INTO JDCC.SubRegion
SELECT 
	nombresubregion as [Nombre_SubRegion],
	codigo_ubigeo as [Codigo_Ubigeo],
	id_region as [ID_Region],
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.subregion;


-- CARGAR DATOS TABLA CIUDAD (DISTRITOS)
SELECT * FROM JDCC.Ciudad;
SELECT * FROM TURISMOPERU_JLLB.JLLB.ciudad;

INSERT INTO JDCC.Ciudad
SELECT 
	nombreciudad as [Nombre_Ciudad],
	codigo_ubigeo as [Codigo_Ubigeo],
	GETDATE() AS [Fecha_Registro],
	id_subregion as [ID_SubRegion]
FROM TURISMOPERU_JLLB.JLLB.ciudad;