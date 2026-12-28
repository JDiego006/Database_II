USE BancoAlimentos_JDCC;
GO

-- Consulta 1: Mostrar los 10  alimentos con mayor cantidad disponible
SELECT TOP 10
Nombre,
Cantidad,
Unidad_Medida,
Fecha_Vencimiento
FROM JDCC.Alimentos
ORDER BY Cantidad DESC;
-- Consulta 2: Listar las 5 empresas donantes activas ordenadas alfabeticamente
SELECT TOP 5
	Razon_Social,
	RUC,	
	Telefono,
	Correo
FROM JDCC.Empresa_Donantes
WHERE Estado = 1
ORDER BY 1 ASC;
-- Consulta 3: Mostrar los 3 alimentos mas proximos a vencer (Fecha de Vencimiento mas cercana)
SELECT TOP 3
	Nombre,
	Fecha_Ingreso,
	Fecha_Vencimiento,
	-- DATEDIFF --> Calcular la diferencia entre dos fechas
	DATEDIFF(DAY, GETDATE(), Fecha_Vencimiento) AS [Dias_Restantes]
FROM JDCC.Alimentos
WHERE Fecha_Vencimiento>GETDATE()
ORDER BY 3 ASC

SELECT TOP 3
	Nombre,
	Fecha_Ingreso,
	Fecha_Vencimiento,
	-- DATEDIFF --> Calcular la diferencia entre dos fechas
	DATEDIFF(DAY, GETDATE(), Fecha_Vencimiento) AS [Dias_Restantes],
	DATEDIFF(WEEK, GETDATE(), Fecha_Vencimiento) AS [Semanas_Restantes]
FROM JDCC.Alimentos
GROUP BY Nombre,Fecha_Ingreso, Fecha_Vencimiento
HAVING DATEDIFF(DAY, GETDATE(), Fecha_Vencimiento) > 0
ORDER BY 3 ASC



-- Consulta 4: Listar las primera 5 organizaciones del distrito de 'Cajamarca'
SELECT TOP 5
	Nombre,
	Distrito,
	Telefono
FROM JDCC.Organizaciones
WHERE Distrito = 'Cajamarca'

-- Consulta 5: Mostrar los 8 alimentos de la categoria 'Lácteos y Derivados'
SELECT TOP 8
	A.Nombre,
	A.Cantidad,
	A.Unidad_Medida,
	C.Nombre_Categoria
FROM JDCC.Alimentos A
INNER JOIN JDCC.Categoria_Alimento C ON A.ID_Categoria = C.ID_Categoria
WHERE C.Nombre_Categoria = 'Lácteos y Derivados'
ORDER BY 2 DESC
-- Consulta 6: Listar las 5

-- Consulta 8: Listar las primeras 3 organizaciones con responsable que contenga Maria
SELECT TOP 3
*
FROM JDCC.Organizaciones
WHERE Responsable LIKE 'MarÍa%'

/* 
	'P%' -- Todos lo que inician con P seguido de cualquier caracter
	'%a' -- Todos los que terminan en A de cualquier anterior
	'%to%' -- Todos los que tenga la palabra 'to' en cualquier parte del texto
	[ACL]% -- Que empieze con la letra A, C o L
	También se pueden utilizar operadores logicos como and, or
*/

-- Consulta 9: Mostrar los 5 alimentos con fecha de vencimiento en el año 2027
SELECT 
	Nombre,
	Cantidad,
	Fecha_Vencimiento
FROM JDCC.Alimentos
WHERE YEAR(Fecha_Vencimiento) = 2027;

-- Consulta 10: Listar las 5 organizaciones de los distritos de 'San Juan de Lurigancho' o 'Comas'
SELECT TOP 5
*
FROM JDCC.Organizaciones
WHERE Distrito = 'San Juan de Lurigancho' OR Distrito = 'Comas'


-- =====================================================================
-- CONSULTAS CON FUNCIONES INTEGRADAS, JOINS, GROUP BY Y HAVING
-- =====================================================================

-- Consulta 1: Contar el número total de entregas realizadas por cada organización

-- Consulta 2: Mostrar las organizaciones que han recibido más de 3 entregas
SELECT 
	O.Nombre AS [Organizacion],
	O.Distrito,
	COUNT(E.ID_Entrega) AS [Total_Entregas]
FROM JDCC.Organizaciones O
INNER JOIN JDCC.Entregas E ON O.ID_Organizacion = E.ID_Organizacion
GROUP BY O.Nombre, O.Distrito
HAVING COUNT(E.ID_Entrega) >= 3

-- Consulta 3: Calcular la cantidad promedio entregada por cada empresa donante


-- Consulta 4: Mostrar las empresas que han donado más de 300 unidades en total

-- Consulta 5: Contar cuántos alimentos de cada categoría han sido donados

-- Consulta 6: Mostrar las categorías con más de 3 alimentos registrados

-- Consulta 7: Encontrar la fecha de la entrega más reciente y la más antigua por organización


-- Consulta 8: Mostrar las organizaciones que han recibido alimentos de más de 5 categorías diferentes

-- Consulta 9: Calcular estadísticas de entregas por distrito

-- Consulta 10: Mostrar las empresas que han donado alimentos con fecha de vencimiento menor a 6 meses
SELECT 
	ED.Razon_Social as [Empresa],
	ED.RUC,
	COUNT(a.ID_Alimento) AS [Alimentos Proximos a Vencer],
	MIN(A.Fecha_Vencimiento) AS [Fecha Mas Cercana],
	SUM(A.Cantidad) AS [Cantidad en Riesgo]
FROM JDCC.Empresa_Donantes ED
INNER JOIN JDCC.Alimentos A ON ED.ID_Empresa = A.ID_Empresa
-- DATEADD, permite sumar o restar cantidad determinadas de tiempo
WHERE a.Fecha_Vencimiento <= DATEADD(MONTH, 6, GETDATE())
GROUP BY ED.Razon_Social, ED.RUC
HAVING COUNT(a.ID_Alimento) > 0
ORDER BY 5 DESC