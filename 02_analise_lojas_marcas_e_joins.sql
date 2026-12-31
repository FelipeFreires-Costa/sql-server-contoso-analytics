USE ContosoRetailDW

--Na tabela dbo.DimProduct, conte quantos produtos existem para cada marca (BrandName).
--Ordene da marca com mais produtos para a com menos produtos.

SELECT BrandName, COUNT(*) as qnt_produtos FROM DimProduct
GROUP BY BrandName
ORDER BY qnt_produtos DESC;

--Usando a mesma consulta do exercício 1,
--adicione uma regra para mostrar apenas as marcas que têm mais de 100 produtos cadastrados.

SELECT BrandName, COUNT(BrandName) as qnt_produtos FROM DimProduct
GROUP BY BrandName
HAVING COUNT(BrandName) > 100
ORDER BY qnt_produtos DESC;

--Na tabela dbo.DimStore, descubra a quantidade de lojas e a soma total de funcionários (EmployeeCount) agrupadas por tipo de loja (StoreType),
--considerando apenas as lojas ativas (Status = 'On').

SELECT storeType, COUNT(StoreType) as qnt_lojas, SUM(EmployeeCount) as qnt_funcionarios  FROM DimStore
WHERE Status = 'On'
GROUP BY StoreType;

--Junte dbo.FactSales com dbo.DimStore (pela coluna StoreKey) e mostre o nome da loja (StoreName) e o valor total vendido (SUM(SalesAmount)) de cada loja.
--Ordene da loja que mais faturou para a que menos faturou.

SELECT D.StoreName, CAST(SUM(F.SalesAmount) AS DECIMAL(12,2)) as valor_vendido
FROM FactSales as F
INNER JOIN DimStore as D
ON F.StoreKey = D.StoreKey
GROUP BY D.StoreName
ORDER BY valor_vendido DESC;

--Junte dbo.FactOnlineSales com dbo.DimDate (pela coluna DateKey).
--Mostre o ano (CalendarYear) e o total vendido (SUM(SalesAmount)) das vendas online. Ordene por ano crescente.

SELECT D.CalendarYear, SUM(F.SalesAmount) as tatal_vendas
FROM FactOnlineSales as F
INNER JOIN DimDate as D
ON F.DateKey = D.DateKey
GROUP BY D.CalendarYear
ORDER BY D.CalendarYear ASC;

--Faça um LEFT JOIN partindo de dbo.DimProduct para dbo.FactSales (pela coluna ProductKey)
--e descubra se existe algum produto cadastrado que nunca foi vendido (ou seja, onde a chave ou venda em FactSales seja NULL).
--Traga o ProductKey e o ProductName.

SELECT D.ProductKey, D.ProductName
FROM DimProduct as D
LEFT JOIN FactSales as F
ON D.ProductKey = F.ProductKey
WHERE F.ProductKey IS NULL;
