-- Creación de la base de datos PROYECTO_EMPRESA_ALIADA_ENTREGABLE_4
CREATE DATABASE PROYECTO_EMPRESA_ALIADA_ENTREGABLE_4;
GO

-- Usar la base de datos recién creada
USE PROYECTO_EMPRESA_ALIADA_ENTREGABLE_4;
GO





USE PROYECTO_EMPRESA_ALIADA_ENTREGABLE_4;
GO

-- Eliminar la tabla si ya existe
IF OBJECT_ID('dbo.DIM_CATEGORY_CLEAN', 'U') IS NOT NULL
    DROP TABLE dbo.DIM_CATEGORY_CLEAN;
GO

-- Crear la tabla de categorías
CREATE TABLE dbo.DIM_CATEGORY_CLEAN (
    id_category INT PRIMARY KEY,
    category NVARCHAR(100) NOT NULL
);
GO

-- Mostrar información de la tabla creada
EXEC sp_help 'dbo.DIM_CATEGORY_CLEAN';
GO






USE PROYECTO_EMPRESA_ALIADA_ENTREGABLE_4;
GO

BULK INSERT dbo.DIM_CATEGORY_CLEAN
FROM 'C:\Users\EMMA\Desktop\DIM_CATEGORY_CLEAN.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,          -- Ignora el encabezado
    FIELDTERMINATOR = ',', -- Separador de columnas
    ROWTERMINATOR = '\n',  -- Fin de línea
    TABLOCK,
    CODEPAGE = '65001'     -- UTF-8
);
GO



-- Vista rápida de los primeros registros
SELECT * FROM dbo.DIM_CATEGORY_CLEAN;







USE PROYECTO_EMPRESA_ALIADA_ENTREGABLE_4;
GO


-- 1. Eliminar tabla si ya existe

IF OBJECT_ID('dbo.DIM_SEGMENT_CLEAN', 'U') IS NOT NULL
    DROP TABLE dbo.DIM_SEGMENT_CLEAN;
GO


-- 2. Crear tabla definitiva

CREATE TABLE dbo.DIM_SEGMENT_CLEAN (
    id_segment INT IDENTITY(1,1) PRIMARY KEY,
    category NVARCHAR(100),
    attr1 NVARCHAR(100),
    attr2 NVARCHAR(100),
    attr3 NVARCHAR(100),
    format NVARCHAR(100),
    segment NVARCHAR(150)
);
GO


-- 3. Crear tabla temporal auxiliar con mismas columnas del CSV

IF OBJECT_ID('tempdb..#TMP_SEGMENT') IS NOT NULL
    DROP TABLE #TMP_SEGMENT;

CREATE TABLE #TMP_SEGMENT (
    category NVARCHAR(100),
    attr1 NVARCHAR(100),
    attr2 NVARCHAR(100),
    attr3 NVARCHAR(100),
    format NVARCHAR(100),
    segment NVARCHAR(150)
);
GO


-- 4. Cargar los datos del CSV a la tabla temporal

BULK INSERT #TMP_SEGMENT
FROM 'C:\Users\EMMA\Desktop\DIM_SEGMENT_CLEAN.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);
GO


-- 5. Insertar los datos desde la tabla temporal a la tabla definitiva

INSERT INTO dbo.DIM_SEGMENT_CLEAN (category, attr1, attr2, attr3, format, segment)
SELECT category, attr1, attr2, attr3, format, segment
FROM #TMP_SEGMENT;
GO


-- 6. Verificar resultados

SELECT TOP 10 * FROM dbo.DIM_SEGMENT_CLEAN;
GO

SELECT COUNT(*) AS TotalFilas FROM dbo.DIM_SEGMENT_CLEAN;
GO








USE PROYECTO_EMPRESA_ALIADA_ENTREGABLE_4;
GO


-- 1. Eliminar la tabla si ya existe

IF OBJECT_ID('dbo.DIM_PRODUCT_CLEAN', 'U') IS NOT NULL
    DROP TABLE dbo.DIM_PRODUCT_CLEAN;
GO


-- 2. Crear tabla definitiva DIM_PRODUCT_CLEAN

CREATE TABLE dbo.DIM_PRODUCT_CLEAN (
    id_product INT IDENTITY(1,1) PRIMARY KEY,
    manufacturer NVARCHAR(100),
    brand NVARCHAR(100),
    item NVARCHAR(100),
    item_description NVARCHAR(255),
    category NVARCHAR(100),
    format NVARCHAR(100),
    attr1 NVARCHAR(100),
    attr2 NVARCHAR(100),
    attr3 NVARCHAR(100)
);
GO


-- 3. Crear tabla temporal auxiliar con las columnas del CSV

IF OBJECT_ID('tempdb..#TMP_PRODUCT') IS NOT NULL
    DROP TABLE #TMP_PRODUCT;

CREATE TABLE #TMP_PRODUCT (
    manufacturer NVARCHAR(100),
    brand NVARCHAR(100),
    item NVARCHAR(100),
    item_description NVARCHAR(255),
    category NVARCHAR(100),
    format NVARCHAR(100),
    attr1 NVARCHAR(100),
    attr2 NVARCHAR(100),
    attr3 NVARCHAR(100)
);
GO


-- 4. Cargar los datos del CSV a la tabla temporal

BULK INSERT #TMP_PRODUCT
FROM 'C:\Users\EMMA\Desktop\DIM_PRODUCT_CLEAN.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,              -- Ignora encabezado
    FIELDTERMINATOR = ',',     -- Separador de columnas
    ROWTERMINATOR = '\n',      -- Fin de línea
    CODEPAGE = '65001',        -- UTF-8
    TABLOCK
);
GO


-- 5. Insertar los datos desde la tabla temporal a la tabla definitiva

INSERT INTO dbo.DIM_PRODUCT_CLEAN (
    manufacturer, brand, item, item_description,
    category, format, attr1, attr2, attr3
)
SELECT
    manufacturer, brand, item, item_description,
    category, format, attr1, attr2, attr3
FROM #TMP_PRODUCT;
GO


-- 6. Verificar resultados

SELECT TOP 10 * FROM dbo.DIM_PRODUCT_CLEAN;
GO

SELECT COUNT(*) AS TotalFilas FROM dbo.DIM_PRODUCT_CLEAN;
GO









USE PROYECTO_EMPRESA_ALIADA_ENTREGABLE_4;
GO


-- 1. Eliminar la tabla si ya existe

IF OBJECT_ID('dbo.DIM_CALENDAR_CLEAN', 'U') IS NOT NULL
    DROP TABLE dbo.DIM_CALENDAR_CLEAN;
GO


-- 2. Crear la tabla definitiva DIM_CALENDAR_CLEAN

CREATE TABLE dbo.DIM_CALENDAR_CLEAN (
    id_calendar INT IDENTITY(1,1) PRIMARY KEY,
    week NVARCHAR(10),
    year INT,
    month INT,
    week_number INT,
    date DATE
);
GO


-- 3. Crear tabla temporal auxiliar con las columnas del CSV

IF OBJECT_ID('tempdb..#TMP_CALENDAR') IS NOT NULL
    DROP TABLE #TMP_CALENDAR;

CREATE TABLE #TMP_CALENDAR (
    week NVARCHAR(10),
    year INT,
    month INT,
    week_number INT,
    date DATE
);
GO


-- 4. Cargar los datos del CSV a la tabla temporal

BULK INSERT #TMP_CALENDAR
FROM 'C:\Users\EMMA\Desktop\DIM_CALENDAR_CLEAN.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,              -- Ignorar encabezado
    FIELDTERMINATOR = ',',     -- Separador de columnas
    ROWTERMINATOR = '\n',      -- Fin de línea
    CODEPAGE = '65001',        -- UTF-8
    TABLOCK
);
GO


-- 5. Insertar los datos desde la tabla temporal a la tabla definitiva

INSERT INTO dbo.DIM_CALENDAR_CLEAN (week, year, month, week_number, date)
SELECT week, year, month, week_number, date
FROM #TMP_CALENDAR;
GO


-- 6. Verificar resultados


SELECT TOP 10 * FROM dbo.DIM_CALENDAR_CLEAN;
GO

SELECT COUNT(*) AS TotalFilas FROM dbo.DIM_CALENDAR_CLEAN;
GO









USE PROYECTO_EMPRESA_ALIADA_ENTREGABLE_4;
GO


-- 1. Eliminar la tabla si ya existe

IF OBJECT_ID('dbo.FACT_SALES_CLEAN', 'U') IS NOT NULL
    DROP TABLE dbo.FACT_SALES_CLEAN;
GO


-- 2. Crear tabla definitiva FACT_SALES_CLEAN

CREATE TABLE dbo.FACT_SALES_CLEAN (
    id_sale INT IDENTITY(1,1) PRIMARY KEY,
    week NVARCHAR(10),
    item_code NVARCHAR(50),
    total_unit_sales NVARCHAR(50),              -- Se deja texto por formato con comas
    total_value_sales NVARCHAR(50),             -- Se deja texto por formato con comas
    total_unit_avg_weekly_sales NVARCHAR(50),   -- Se deja texto por formato con comas
    region NVARCHAR(100)
);
GO


-- 3. Crear tabla temporal auxiliar con las columnas del CSV

IF OBJECT_ID('tempdb..#TMP_SALES') IS NOT NULL
    DROP TABLE #TMP_SALES;

CREATE TABLE #TMP_SALES (
    week NVARCHAR(10),
    item_code NVARCHAR(50),
    total_unit_sales NVARCHAR(50),
    total_value_sales NVARCHAR(50),
    total_unit_avg_weekly_sales NVARCHAR(50),
    region NVARCHAR(100)
);
GO


-- 4. Cargar los datos del CSV a la tabla temporal

BULK INSERT #TMP_SALES
FROM 'C:\Users\EMMA\Desktop\FACT_SALES_CLEAN.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,              -- Ignorar encabezado
    FIELDTERMINATOR = ',',     -- Separador de columnas
    ROWTERMINATOR = '\n',      -- Fin de línea
    CODEPAGE = '65001',        -- UTF-8
    TABLOCK
);
GO


-- 5. Insertar los datos desde la tabla temporal a la tabla definitiva

INSERT INTO dbo.FACT_SALES_CLEAN (
    week, item_code, total_unit_sales,
    total_value_sales, total_unit_avg_weekly_sales, region
)
SELECT
    week, item_code, total_unit_sales,
    total_value_sales, total_unit_avg_weekly_sales, region
FROM #TMP_SALES;
GO


-- 6. Verificar resultados

SELECT TOP 10 * FROM dbo.FACT_SALES_CLEAN;
GO

SELECT COUNT(*) AS TotalFilas FROM dbo.FACT_SALES_CLEAN;
GO





USE PROYECTO_EMPRESA_ALIADA_ENTREGABLE_4;
GO

-- Verificación: unir productos con ventas
SELECT 
    P.item AS ProductCode,
    P.brand,
    P.category,
    S.week,
    S.region,
    S.total_unit_sales,
    S.total_value_sales
FROM dbo.FACT_SALES_CLEAN AS S
INNER JOIN dbo.DIM_PRODUCT_CLEAN AS P
    ON S.item_code = P.item;
GO







-- Ventas totales por categoría
SELECT 
    P.category,
    SUM(CAST(REPLACE(S.total_value_sales, ',', '.') AS DECIMAL(18,2))) AS Total_Ventas
FROM dbo.FACT_SALES_CLEAN AS S
INNER JOIN dbo.DIM_PRODUCT_CLEAN AS P
    ON S.item_code = P.item
GROUP BY P.category
ORDER BY Total_Ventas DESC;
GO








-- Ventas totales por nombre de categoría
SELECT 
    C.category AS Nombre_Categoria,
    SUM(CAST(REPLACE(S.total_value_sales, ',', '.') AS DECIMAL(18,2))) AS Total_Ventas
FROM dbo.FACT_SALES_CLEAN AS S
INNER JOIN dbo.DIM_PRODUCT_CLEAN AS P
    ON S.item_code = P.item
INNER JOIN dbo.DIM_CATEGORY_CLEAN AS C
    ON P.category = C.id_category
GROUP BY C.category
ORDER BY Total_Ventas DESC;
GO







-- Ventas totales por región
SELECT 
    S.region,
    SUM(CAST(REPLACE(S.total_value_sales, ',', '.') AS DECIMAL(18,2))) AS Total_Ventas
FROM dbo.FACT_SALES_CLEAN AS S
GROUP BY S.region
ORDER BY Total_Ventas DESC;
GO







-- Ventas totales por semana (unión con calendario)
SELECT 
    C.year,
    C.month,
    C.week,
    SUM(CAST(REPLACE(S.total_value_sales, ',', '.') AS DECIMAL(18,2))) AS Total_Ventas
FROM dbo.FACT_SALES_CLEAN AS S
INNER JOIN dbo.DIM_CALENDAR_CLEAN AS C
    ON S.week = C.week
GROUP BY C.year, C.month, C.week
ORDER BY C.year, C.month, C.week;
GO

