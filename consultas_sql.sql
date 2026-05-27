-- =============================================
-- ANÁLISIS DE VENTAS CON SQL
-- Base de datos: Northwind
-- Autor: Alan Erut
-- GitHub: https://github.com/alanerut94
-- =============================================


-- ---------------------------------------------
-- 1. FILTRO BÁSICO POR CATEGORÍA
-- Productos de las primeras 3 categorías
-- ---------------------------------------------
SELECT * FROM Products
WHERE CategoryID BETWEEN 1 AND 3
ORDER BY CategoryID ASC
LIMIT 8;


-- ---------------------------------------------
-- 2. FILTRO POR RANGO DE PRECIO
-- Productos entre $5 y $30
-- ---------------------------------------------
SELECT ProductID, ProductName, Price 
FROM Products
WHERE Price BETWEEN 5 AND 30
ORDER BY ProductID ASC
LIMIT 10;


-- ---------------------------------------------
-- 3. JOIN DE 3 TABLAS
-- Órdenes con detalle de productos y precios
-- ---------------------------------------------
SELECT 
    o.OrderID,
    p.ProductName,
    od.Quantity,
    p.Price
FROM orders o
INNER JOIN orderdetails od ON o.OrderID = od.OrderID
INNER JOIN products p ON od.ProductID = p.ProductID
WHERE Price BETWEEN 5 AND 20
ORDER BY Price ASC
LIMIT 15;


-- ---------------------------------------------
-- 4. COLUMNA CALCULADA
-- Total por línea de orden (cantidad x precio)
-- ---------------------------------------------
SELECT 
    o.OrderID,
    p.ProductName,
    od.Quantity,
    p.Price,
    od.Quantity * p.Price AS total_linea
FROM orders o
INNER JOIN orderdetails od ON o.OrderID = od.OrderID
INNER JOIN products p ON od.ProductID = p.ProductID
WHERE Price BETWEEN 5 AND 20
ORDER BY total_linea DESC
LIMIT 15;


-- ---------------------------------------------
-- 5. AGREGACIÓN - TOP 5 PRODUCTOS MÁS VENDIDOS
-- Ranking por unidades totales vendidas
-- ---------------------------------------------
SELECT 
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS total_vendido
FROM orderdetails od
INNER JOIN products p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY total_vendido DESC
LIMIT 5;
