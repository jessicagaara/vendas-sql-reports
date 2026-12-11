-- =====================================================================
-- Relatórios de vendas: as 15 perguntas da atividade
-- MySQL 8.0 · rode depois do criar_banco.sql
-- =====================================================================
USE vendas_sql_reports;

-- =====================================================================
-- NÍVEL BÁSICO (SELECT, WHERE, ORDER BY)
-- =====================================================================

-- 1. Nomes dos clientes e contatos localizados na Alemanha (Germany)
SELECT CustomerName, ContactName
FROM Customers
WHERE Country = 'Germany'
ORDER BY CustomerName;

-- 2. Produtos da categoria 'Beverages' (CategoryID 1), do mais caro para o mais barato
SELECT p.ProductName, p.Price
FROM Products p
JOIN Categories c ON c.CategoryID = p.CategoryID
WHERE c.CategoryName = 'Beverages'
ORDER BY p.Price DESC;

-- 3. Sobrenome, nome, data de nascimento e notas do funcionário 4
SELECT LastName, FirstName, BirthDate, Notes
FROM Employees
WHERE EmployeeID = 4;

-- =====================================================================
-- NÍVEL INTERMEDIÁRIO (agregação, GROUP BY, JOINs simples)
-- =====================================================================

-- 4. Número de clientes por país, do maior para o menor
SELECT Country, COUNT(*) AS TotalClientes
FROM Customers
GROUP BY Country
ORDER BY TotalClientes DESC, Country;

-- 5. Fornecedores de produtos da categoria 'Seafood' (CategoryID 8)
SELECT DISTINCT s.SupplierName
FROM Suppliers s
JOIN Products p   ON p.SupplierID = s.SupplierID
JOIN Categories c ON c.CategoryID = p.CategoryID
WHERE c.CategoryName = 'Seafood'
ORDER BY s.SupplierName;

-- 6. Produto mais caro e produto mais barato
SELECT ProductName, Price,
       CASE WHEN Price = (SELECT MAX(Price) FROM Products) THEN 'Mais caro' ELSE 'Mais barato' END AS Tipo
FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products)
   OR Price = (SELECT MIN(Price) FROM Products)
ORDER BY Price DESC;

-- 7. Número total de pedidos por transportadora
SELECT sh.ShipperName, COUNT(o.OrderID) AS TotalPedidos
FROM Shippers sh
LEFT JOIN Orders o ON o.ShipperID = sh.ShipperID
GROUP BY sh.ShipperID, sh.ShipperName
ORDER BY TotalPedidos DESC;

-- 8. Quantidade média de produtos vendidos por pedido
--    (soma as quantidades de cada pedido e tira a média entre os pedidos)
SELECT ROUND(AVG(TotalItens), 2) AS MediaProdutosPorPedido
FROM (
    SELECT OrderID, SUM(Quantity) AS TotalItens
    FROM OrderDetails
    GROUP BY OrderID
) AS por_pedido;

-- 9. Nome completo de cada funcionário e o número de pedidos que processou
SELECT CONCAT(e.FirstName, ' ', e.LastName) AS Funcionario, COUNT(o.OrderID) AS TotalPedidos
FROM Employees e
LEFT JOIN Orders o ON o.EmployeeID = e.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY TotalPedidos DESC;

-- 10. Quantos pedidos foram feitos em julho de 1996
SELECT COUNT(*) AS PedidosJulho1996
FROM Orders
WHERE YEAR(OrderDate) = 1996 AND MONTH(OrderDate) = 7;

-- =====================================================================
-- NÍVEL AVANÇADO (várias junções, HAVING, cálculos)
-- =====================================================================

-- 11. Clientes com mais de 3 pedidos em dezembro de 1997
SELECT c.CustomerName, COUNT(o.OrderID) AS Pedidos
FROM Customers c
JOIN Orders o ON o.CustomerID = c.CustomerID
WHERE YEAR(o.OrderDate) = 1997 AND MONTH(o.OrderDate) = 12
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(o.OrderID) > 3
ORDER BY Pedidos DESC;

-- 12. Produtos com quantidade total vendida inferior a 50
--     (LEFT JOIN para incluir também produto que nunca foi vendido)
SELECT p.ProductName, COALESCE(SUM(od.Quantity), 0) AS QuantidadeVendida
FROM Products p
LEFT JOIN OrderDetails od ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
HAVING COALESCE(SUM(od.Quantity), 0) < 50
ORDER BY QuantidadeVendida;

-- 13. Fornecedores do Japão que fornecem produtos da categoria 'Seafood'
SELECT DISTINCT s.SupplierName
FROM Suppliers s
JOIN Products p   ON p.SupplierID = s.SupplierID
JOIN Categories c ON c.CategoryID = p.CategoryID
WHERE s.Country = 'Japan' AND c.CategoryName = 'Seafood';

-- 14. Receita total (preço x quantidade) do pedido 10248
SELECT od.OrderID, SUM(p.Price * od.Quantity) AS Receita
FROM OrderDetails od
JOIN Products p ON p.ProductID = od.ProductID
WHERE od.OrderID = 10248
GROUP BY od.OrderID;

-- 15. Funcionários fluentes em francês (Notes) que atenderam pedidos de clientes de Londres
SELECT DISTINCT e.FirstName, e.LastName
FROM Employees e
JOIN Orders o    ON o.EmployeeID = e.EmployeeID
JOIN Customers c ON c.CustomerID = o.CustomerID
WHERE e.Notes LIKE '%French%'
  AND c.City = 'London'
ORDER BY e.LastName;
