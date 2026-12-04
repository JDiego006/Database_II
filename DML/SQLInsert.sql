-- Formas de INSERTAR DATOS
USE Turismo_JDCC;
GO
-- 1ra Forma (Larga)
SELECT * FROM JDCC.Pais;

INSERT INTO JDCC.Pais (NombrePais, CodigoIso, Fecha_Registro) VALUES
('Perú','PER',GETDATE())
-- Sirve para reiniciar el identity
DBCC checkident ('JDCC.Pais', reseed, 0) 

DELETE JDCC.Pais;

-- 2da Forma

INSERT INTO JDCC.Pais VALUES 
('Argentina','ARG',GETDATE())

-- 3ra Forma
-- Usando otra tabla de otra base de datos
INSERT INTO JDCC.Pais (NombrePais, CodigoIso)
SELECT c.Country,
       UPPER(LEFT(c.Country, 3))
FROM (
        SELECT DISTINCT Country
        FROM Northwind.dbo.Customers
        WHERE Country IS NOT NULL
     ) AS c
WHERE c.Country NOT IN (SELECT NombrePais FROM JDCC.Pais);
GO