USE ContosoRetailDW

SELECT ProductName, BrandName, UnitPrice FROM DimProduct

--Quais são as marcas (BrandName) diferentes que existem cadastradas na tabela dbo.DimProduct

SELECT DISTINCT BrandName, ProductName
FROM DimProduct
ORDER BY BrandName ASC

--Na tabela dbo.DimProduct, liste o nome e o preço dos produtos que custam mais de 500

SELECT UnitPrice , ProductName

FROM DimProduct

WHERE UnitPrice > 500
ORDER BY UnitPrice DESC

--Na tabela dbo.DimCustomer, encontre os clientes que são do sexo feminino

SELECT Gender, FirstName, LastName, EmailAddress FROM DimCustomer
WHERE Gender  = 'F'
AND EmailAddress IS NOT NULL

--Múltiplas condições (IN):
SELECT StoreName, Status, StoreType  FROM DimStore
WHERE Status = 'On'
AND StoreType IN ('Online', 'Reseller')

--Primeira agregação (COUNT, SUM, AVG): Usando a tabela dbo.FactSales, descubra em uma única consulta:
--O total de linhas (registros de venda) na tabela.
--A quantidade total de itens vendidos (SalesQuantity).
--O valor médio de venda (SalesAmount).

SELECT COUNT(*) as Total_Registro, SUM(SalesQuantity) as Quantidade_Total, AVG(SalesAmount) as Media_Vendas FROM FactSales