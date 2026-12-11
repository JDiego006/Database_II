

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

-- CARGAR DATOS TABLA DIRECCION

SELECT * FROM JDCC.Direccion;
SELECT * FROM TURISMOPERU_JLLB.JLLB.direccion;

INSERT INTO JDCC.direccion
SELECT
    id_ciudad as [ID_Ciudad],
    -- Extraer tipo de vía
    LEFT(calle, CHARINDEX(' ', calle) - 1) AS Tipo_Calle,
    -- Extraer nombre de la calle
	GETDATE() as fecha_registro,
    LTRIM(
        SUBSTRING(
		calle,
		CHARINDEX(' ', calle) + 1,
        LEN(calle)
    )) AS Calle,
    numero as [Numero],
    referencia as [Referencia],
    codigo_postal as [Codigo_Postal],
    latitud as [Latitud],
    longitud as [Longitud], 
    altitud as [Altitud]
FROM TURISMOPERU_JLLB.jllb.DIRECCION




-- Tabla Cargo
SELECT * FROM RRHH.Cargo;
SELECT * FROM TURISMOPERU_JLLB.JLLB.cargo;

INSERT INTO RRHH.Cargo
SELECT 
	nombre AS [Nombre_Cargo],
	GETDATE() AS [Fecha_Registro],
	descripcion AS [Descripcion],
	salario_base AS [Salario_Base]
FROM TURISMOPERU_JLLB.JLLB.cargo;



-- Tipo documento

SELECT * FROM RRHH.TipoDocumento
SELECT * FROM TURISMOPERU_JLLB.JLLB.tipo_documento;

INSERT INTO RRHH.TipoDocumento
SELECT 
	nombredoc AS [Nombre_Doc],
	abreviatura as [Abreviatura],
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.tipo_documento;

-- Tipo Transporte

SELECT * FROM Transporte.Tipo_Transporte
SELECT * FROM TURISMOPERU_JLLB.JLLB.tipo_transporte

INSERT INTO Transporte.Tipo_Transporte
SELECT 
	nombre as [Nombre],
	descripcion AS [Descripcion],
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.tipo_transporte


select * from Ventas.Medio_Pago;
select * from TURISMOPERU_JLLB.JLLB.medio_pago


INSERT INTO Ventas.Medio_Pago
SELECT 
	nombre AS [Nombre_Medio],
	tipo AS [Tipo],
	comision_porcentaje AS [Comision_Porcentaje],
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.medio_pago
WHERE Tipo IN ('Efectivo', 'Tarjeta', 'Transferencia', 'Billetera Digital')



 -- Tipo paquete
SELECT * FROM Lugar.Tipo_Paquete;
SELECT * FROM TURISMOPERU_JLLB.JLLB.tipo_paquete;

INSERT INTO Lugar.Tipo_Paquete
SELECT 
	nombre as [Nombre],
	descripcion as [Descripcion],
	getdate() as Fecha_Registro
FROM TURISMOPERU_JLLB.JLLB.tipo_paquete;

-- Tipo_Habitacion
SELECT * FROM Hospedaje.Tipo_Alojamiento;
SELECT * FROM TURISMOPERU_JLLB.JLLB.tipo_alojamiento;

INSERT INTO Hospedaje.Tipo_Alojamiento
SELECT
	Nombre_Tipo,
	Descripcion,
	Icono_URL,
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.tipo_alojamiento;

-- Tabla Categoria_Proveedor
 SELECT * FROM Compras.Categoria_Proveedor;
 SELECT * FROM TURISMOPERU_JLLB.JLLB.categoria_proveedor;

 INSERT INTO Compras.Categoria_Proveedor
 SELECT 
	nombrecategoriaproveedor as [Nombre_Categoria_Proveedor],
	descripcion AS [Descripcion],
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.categoria_proveedor;


-- Tabla estado reserva
SELECT * FROM Ventas.Estado_Reserva;
SELECT * FROM TURISMOPERU_JLLB.JLLB.estado_reserva;

INSERT INTO Ventas.Estado_Reserva
SELECT 
	nombre AS [Nombre],
	descripcion AS [Descripcion],
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.estado_reserva

-- Tabla lugar_turistico
SELECT * FROM Lugar.Lugar_Turistico;
SELECT * FROM TURISMOPERU_JLLB.JLLB.lugar_turistico;

INSERT INTO Lugar.Lugar_Turistico
SELECT 
	nombre AS [Nombre],
	descripcion AS [Descripcion],
	precio_entrada AS [Precio_Entrada],
	horario_apertura AS [Horario_Apertura],
	horario_cierre AS [Horario_Cierre],
	calificacion as [Calificacion],
	estado AS [Estado],
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.lugar_turistico



-- Paquete 
SELECT * FROM Lugar.Paquete
SELECT * FROM TURISMOPERU_JLLB.JLLB.Paquete

INSERT INTO Lugar.Paquete
SELECT 
	nombre as [Nombre_Paquete],
	id_tipo_paquete as [ID_Tipo_Paquete],
	duracion_dias AS [Duracion_Dias],
	duracion_noches AS [Duracion_Noches],
	precio_base AS [Precio_Base],
	precio_por_persona_adicional AS [Precio_Persona_Adicional],
	capacidad_minima AS [Capacidad_Min],
	capacidad_maxima AS [Capacidad_Max],
	incluye_hospedaje AS [Inc_Hospedaje],
	incluye_transporte AS [Inc_Transporte],
	incluye_alimentacion AS [Inc_Alimentacion],
	incluye_guia AS [Inc_Guia],
	estado as [Estado_Paquete],
	GETDATE() AS [Fecha_Registro],
	descripcion
FROM TURISMOPERU_JLLB.JLLB.Paquete
WHERE estado IN ('Activo', 'Inactivo', 'Promocion');

-- Tabla paquete_lugar
SELECT * FROM lugar.Paquete_Lugar;
SELECT * FROM TURISMOPERU_JLLB.JLLB.paquete_lugar;

INSERT INTO lugar.Paquete_Lugar
SELECT
	id_paquete AS [ID_Paquete],
	id_lugarturistico AS [ID_Lugar_Turistico],
	orden_visita AS [Orden_Visita],
	tiempo_visita_horas AS [Tiempo_Visita_Horas],
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.paquete_lugar;

-- Tabla direccion_lugar 
SELECT * FROM Lugar.Direccion_Lugar_Turistico;
SELECT * FROM TURISMOPERU_JLLB.JLLB.direccion_lugarturistico;

INSERT INTO Lugar.Direccion_Lugar_Turistico
SELECT 
	id_lugarturistico AS [ID_Lugar_Turistico],
	id_direccion AS [ID_Direccion],
	tipo_direccion AS [Tipo_Direccion],
	Punto_Referencia AS [Referencia],
	es_principal AS [Es_Principal],
	getdate() as [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.direccion_lugarturistico;

-- Tabla RRHH PERSONA

SELECT * FROM RRHH.Persona;
SELECT * FROM TURISMOPERU_JLLB.JLLB.Persona;

INSERT INTO RRHH.Persona
SELECT
	tipo_persona AS [Tipo_Persona],
	nombres AS [Nombres],
	apaterno AS [Apellido_Materno],
	amaterno AS [Apellido_Materno],
	razon_social AS [Razon_Social],
	nombre_comercial AS [Nombre_Comercial],
	id_tipo_documento AS [ID_Tipo_Documento],
	numero_documento AS [Numero_Documento],
	telefono AS [Telefono],
	email AS [Email],
	id_nacionalidad AS [ID_Nacionalidad],
	estado AS [Estado], 
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.Persona;

SELECT * FROM Compras.Proveedor;
SELECT * FROM Turismo_JLLB.Compras.Proveedor;

INSERT INTO Turismo_JDCC.Compras.Proveedor
SELECT 
	idpersona AS [ID_Persona],
	idcat_proveedor as [ID_Categoria_Proveedor],
	cod_proveedor as [Codigo_Proveedor],
	fecha_inicio_relacion as [Fecha_Inicio_Relacion],
	fecha_fin_relacion as [Fecha_Fin_Relacion],
	sitio_web as [Sitio_Web],
	requiere_contrato as [Requiere_Contrato],
	observaciones as [Observaciones],
	estado_proveedor as [Estado_Proveedor],
	GETDATE() AS [Fecha_Registro]
FROM Turismo_JLLB.Compras.Proveedor;

	

SELECT * FROM Turismo_JDCC.RRHH.Direccion_Proveedor;
SELECT * FROM Turismo_JLLB.Compras.Direccion_Proveedor;

INSERT INTO	Turismo_JDCC.RRHH.Direccion_Proveedor
SELECT 
	idpersona as [ID_Persona],
	iddireccion as [ID_Direccion],
	tipo_direccion as [Tipo_Direccion],
	estado_proveedor as [Estado_Direccion],
	getdate() as [Fecha_Registro],
	es_principal as [Es_Principal]
FROM Turismo_JLLB.Compras.Direccion_Proveedor
WHERE tipo_direccion IN ('Casa', 'Envio', 'Física', 'Atención', 'Pago', 'Sucursal', 'Almacen', 'Operativa');

-- Hospedaje Alojamiento
SELECT * FROM Hospedaje.Alojamiento;
SELECT * FROM TURISMOPERU_JLLB.JLLB.alojamiento;

INSERT INTO Hospedaje.Alojamiento
SELECT 
	id_tipoalojamiento as [ID_Tipo_Alojamiento],
	Nombre,
	Telefono,
	Email as [Correo],
	Categoria_Estrellas,
	GETDATE() AS [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.alojamiento;

-- Tabla direccion_alojamiento
select * from Hospedaje.Direccion_Alojamiento;
select * from TURISMOPERU_JLLB.JLLB.direccion_alojamiento

insert into Hospedaje.Direccion_Alojamiento
select 
	id_alojamiento as [ID_Alojamiento],
	id_direccion as [ID_Direccion],
	tipo_direccion as [Tipo_Direccion],
	Punto_Referencia as [Referencia],
	es_principal as [Es_Principal],
	GETDATE() as [Fecha_Registro]
FROM TURISMOPERU_JLLB.JLLB.direccion_alojamiento


