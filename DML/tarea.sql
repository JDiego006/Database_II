USE Turismo_JDCC;

SELECT * FROM RRHH.Persona;



INSERT INTO RRHH.Persona VALUES
('N','Juan Diego','Correa','Chávez','Juan Diego Correa Chávez', NULL,1,'60808601','(+51) 912832777','jdcc@demo.pe',142,'Activo',getdate());

SELECT * FROM RRHH.Persona 
WHERE Apellido_Paterno = 'Correa'

SELECT * FROM Ventas.Cliente

INSERT INTO Ventas.Cliente VALUES 
(111, GETDATE(),'2006-08-08', 'Masculino',NULL,NULL,NULL,NULL,2,'Bronces')


SELECT * FROM Ventas.Cliente
WHERE ID_Persona = 111;

UPDATE JDCC.Direccion 
SET 
	Tipo_Calle = 'Av.',
	Calle = 'Atahualpa',
	Numero = 120,
	Referencia = 'Frente Capac Ñan'
WHERE ID_Direccion = 57;

SELECT * FROM RRHH.Empleado

INSERT INTO RRHH.Empleado VALUES 
(111,7,GETDATE(),'EMP-067','2023-08-25', NULL, 'Indeterminado','Activo','General','General',NULL,NULL,NULL,NULL);


SELECT * FROM RRHH.Empleado
WHERE ID_Persona = 111;

SELECT * FROM Compras.Proveedor;

INSERT INTO Compras.Proveedor VALUES
(111,3,'PROV-00067','2025-12-22',NULL,NULL,0,NULL,'Activo',GETDATE())

SELECT * FROM Compras.Proveedor
WHERE ID_Persona = 111;


SELECT * FROM JDCC.Ciudad
SELECT * FROM JDCC.Direccion

INSERT INTO JDCC.Direccion VALUES
(552,'Jr.',GETDATE(),'Libertad',237,'Espaldas del mercado San Martin','06003',NULL,NULL,NULL)

SELECT * FROM JDCC.Direccion
WHERE ID_Direccion = 67

SELECT * FROM Ventas.Direccion_Cliente

INSERT INTO Ventas.Direccion_Cliente VALUES
(111,67,'Casa','Activo',GETDATE(),1)

SELECT * FROM Ventas.Direccion_Cliente
WHERE ID_Persona = 111

SELECT * FROM RRHH.Direccion_Proveedor

INSERT INTO RRHH.Direccion_Proveedor VALUES
(111,67,'Operativa','Activo',GETDATE(),1)

SELECT * FROM RRHH.Direccion_Proveedor
WHERE ID_Persona = 111

SELECT * FROM Ventas.Reserva
INSERT INTO Ventas.Reserva VALUES
('RES-2026-0101',111,20,21,7,15,GETDATE(),'2026-11-14','2026-11-20',4,3780.75,2,'Se confirmo la reserva',GETDATE())

SELECT * FROM Ventas.Reserva
WHERE ID_Cliente = 111;



SELECT * FROM Transporte.Reserva_Transporte;
SELECT * FROM Turismo_JLLB.Transporte.Reserva_Transporte
INSERT INTO Transporte.Reserva_Transporte
VALUES (100, 10, '2026-07-27', '05:00:00.0000000', '18:00:00.0000000', 'Hostal Cielo', 'Campamento Montaña 7 Colores', 350.00, GETDATE());


SELECT * FROM Transporte.Reserva_Transporte
WHERE ID_Reserva = 100;

SELECT * FROM Hospedaje.Reserva_Habitacion;

INSERT INTO Hospedaje.Reserva_Habitacion VALUES
(100,30,'2026-09-12','2026-10-01',356.70,GETDATE())


SELECT * FROM Hospedaje.Reserva_Habitacion
WHERE ID_Reserva = 100

SELECT * FROM JDCC.Direccion
WHERE ID_Direccion = 57


select * from JDCC.Direccion

DELETE JDCC.Direccion
WHERE ID_Direccion = 65;


SELECT 
    s.name AS Esquema,
    t.name AS Tabla,
    dp.name AS Usuario,
    SUM(p.rows) AS TotalRegistros
FROM sys.tables t
INNER JOIN sys.schemas s ON t.schema_id = s.schema_id
INNER JOIN sys.database_principals dp ON s.principal_id = dp.principal_id
INNER JOIN sys.partitions p ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1) -- 0 = Heap, 1 = Clustered Index (asegura contar las filas correctamente)
GROUP BY s.name, t.name, dp.name
ORDER BY s.name, t.name;
