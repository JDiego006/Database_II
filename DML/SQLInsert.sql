-- Formas de INSERTAR DATOS
USE Turismo_JDCC;
GO
-- 1ra Forma (Larga)
SELECT * FROM JDCC.Pais;

INSERT INTO JDCC.Pais (NombrePais, CodigoIso, Fecha_Registro) VALUES
('Perú','PER',GETDATE())

DBCC checkident ('JDCC.Pais', reseed, 0) 

DELETE JDCC.Pais;

-- 2da Forma

INSERT INTO JDCC.Pais VALUES 
('Argentina','ARG',GETDATE())
-- 3ra Forma
-- Haciendo select de otra tabla