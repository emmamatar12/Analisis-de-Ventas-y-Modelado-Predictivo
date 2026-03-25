# Análisis de Ventas y Modelado Predictivo

De Literatura a Ciencia de Datos.  
Trabajo donde la estrategia, la creatividad y la analítica convergen.

---

## Descripción

Este proyecto desarrolla un flujo completo de análisis de datos, desde la preparación y limpieza hasta la visualización y modelado.

El objetivo es transformar datos de ventas en información estructurada que permita entender el comportamiento del negocio, identificar patrones y construir modelos analíticos.

---

## Dataset
https://drive.google.com/drive/folders/1JlcHQcH13W_4ftzciArXNhtTFyMpEry7?usp=sharing

El análisis se basa en múltiples tablas:

- FACT_SALES → ventas (122,002 registros)
- DIM_PRODUCT → información de productos
- DIM_SEGMENT → segmentación
- DIM_CATEGORY → categorías
- DIM_CALENDAR → información temporal

---

## Metodología

### 1. ETL y modelado en SQL Server

- Creación de base de datos
- Definición de tablas limpias (DIM y FACT)
- Uso de BULK INSERT para carga de datos
- Validación de registros (SELECT, COUNT)
- Separación de tablas staging y finales

---

### 2. Limpieza y transformación (Python)

- Carga de datos desde CSV y Excel  
- Validación estructural (`.info()`, `.describe()`)  
- Manejo de valores nulos  
- Eliminación de duplicados  
- Filtrado de datos inválidos (ventas ≤ 0)  
- Integración de tablas  

---

### 3. Análisis exploratorio (EDA)

- Distribución de ventas  
- Comparación por categoría, segmento y región  
- Identificación de outliers  
- Tendencias temporales  

---

### 4. Segmentación de datos

- Agrupación por producto y región  
- Codificación de variables categóricas  
- Escalado de variables  
- Preparación de dataset para análisis  

---

### 5. Modelado de series de tiempo

- Conversión a formato temporal  
- Agregación semanal  
- Detección de outliers (IQR)  
- Corrección mediante interpolación  
- División en entrenamiento y prueba  

---

### 6. Visualización (Power BI)

- KPIs de ventas  
- Tendencias temporales  
- Análisis por categoría  
- Mapa geográfico  
- Filtros interactivos  

---

## Hallazgos principales

- Las ventas presentan variabilidad con picos puntuales  
- Se detectaron valores atípicos que afectan el análisis  
- Existe concentración de ventas en ciertos productos  
- La estructura temporal permite modelado predictivo  
- La integración de datos permite análisis multidimensional  

---

## Tecnologías utilizadas

- SQL Server  
- Python (Pandas, NumPy, Scikit-learn)  
- Power BI  

---

## Contenido del proyecto

En este repositorio encontrarás:

- Scripts SQL (ETL y modelado de datos)  
- Scripts de limpieza y transformación (Python)  
- Análisis exploratorio  
- Modelado y preparación de datos  
- Dashboard en Power BI  

---

## Autor

Emmanuel Mata  
📩 emmanuelmata111@gmail.com
