# **Geração de Relatórios e Análise de Dados de Vendas**

## **Visão Geral**
Este projeto tem como objetivo demonstrar a análise e geração de relatórios de vendas a partir de um banco de dados simulado. Utilizando **MySQL** e a linguagem **SQL**, este projeto é focado em aprender e aplicar junções de tabelas, funções de agregação e filtragem para responder a perguntas estratégicas sobre vendas, clientes, fornecedores e funcionários de uma empresa fictícia.

Este repositório contém o script do banco, os dados em CSV e as consultas SQL que resolvem 15 questões de negócios essenciais, divididas em três níveis de complexidade.

## **Objetivo**
O objetivo principal do projeto é permitir que os alunos desenvolvam habilidades práticas no uso de SQL, focando em:
- Realizar junções de tabelas para combinar dados de múltiplas fontes.
- Aplicar funções de agregação (como **COUNT()**, **SUM()**, **AVG()**) para gerar métricas de negócios.
- Gerar relatórios detalhados sobre as operações de vendas, desempenho de funcionários e análise de fornecedores.

## **Estrutura do Banco de Dados**
O banco de dados simula as operações de vendas de uma empresa fictícia e contém as seguintes tabelas principais:

| Tabela       | Descrição                                        | Colunas Chave para Relações                  |
|--------------|--------------------------------------------------|----------------------------------------------|
| **Customers** | Detalhes dos clientes (Nome, País, Cidade)      | CustomerID                                  |
| **Employees** | Informações sobre os funcionários de vendas     | EmployeeID                                  |
| **Orders**    | Detalhes dos pedidos (Data, Cliente, Vendedor)  | OrderID, CustomerID, EmployeeID, ShipperID  |
| **Products**  | Produtos vendidos (Nome, Preço, Fornecedor)     | ProductID, SupplierID, CategoryID           |
| **OrderDetails**| Detalhes sobre cada item de um pedido (Quantidade) | OrderID, ProductID                        |
| **Categories**| Classificação dos produtos (Ex: Bebidas)        | CategoryID                                  |
| **Suppliers** | Fornecedores de produtos                        | SupplierID                                  |
| **Shippers**  | Transportadoras que realizam os envios          | ShipperID                                   |

## **Consultas Resolvidas**
O projeto responde a 15 questões de negócios importantes, distribuídas por três níveis de complexidade:

### **Nível Básico**
1. **Clientes na Alemanha**: Liste os nomes dos clientes e os contatos localizados no país 'Germany'.
2. **Produtos da Categoria 'Beverages'**: Liste os produtos e preços da categoria 'Beverages', ordenando por preço.
3. **Detalhes do Funcionário**: Mostre o nome, sobrenome, data de nascimento e as notas de um funcionário específico.

### **Nível Intermediário**
4. **Contagem de Clientes por País**: Mostre a contagem de clientes por país, ordenando em ordem decrescente.
5. **Fornecedores de 'Seafood'**: Liste os fornecedores que fornecem produtos classificados como 'Seafood'.
6. **Produto Mais Caro e Mais Barato**: Encontre o produto mais caro e o mais barato.
7. **Pedidos por Transportadora**: Calcule o número total de pedidos processados por cada transportadora.
8. **Média de Produtos Vendidos por Pedido**: Calcule a quantidade média de produtos vendidos por pedido.
9. **Pedidos por Funcionário**: Liste o nome completo do funcionário e o número total de pedidos que ele processou.
10. **Pedidos em Julho de 1996**: Conte quantos pedidos foram realizados em julho de 1996.

### **Nível Avançado**
11. **Clientes com Mais de 3 Pedidos em Dezembro de 1997**: Liste os nomes dos clientes que fizeram mais de 3 pedidos nesse mês.
12. **Produtos com Baixas Vendas**: Liste os produtos cuja quantidade total vendida é inferior a 50.
13. **Fornecedores no Japão e Categoria 'Seafood'**: Liste os fornecedores localizados no Japão que fornecem produtos na categoria 'Seafood'.
14. **Cálculo da Receita de um Pedido**: Calcule o valor total da receita de um pedido específico (ex: OrderID 10248).
15. **Funcionários Fluentes em Francês em Londres**: Liste os funcionários que falam francês e trabalharam em pedidos feitos por clientes de Londres.

## **Tecnologias Utilizadas**
- **MySQL**: Sistema de gerenciamento de banco de dados relacional utilizado para armazenar e manipular os dados de vendas.
- **SQL**: Linguagem de consulta estruturada utilizada para escrever as consultas que respondem às perguntas de negócios.

## **Arquivos do Repositório**

| Arquivo | Conteúdo |
|---|---|
| `criar_banco.sql` | cria o banco `vendas_sql_reports`, as 8 tabelas (com chaves estrangeiras) e importa os CSVs |
| `consultas.sql` | as 15 consultas, comentadas e na ordem das perguntas |
| `dados/` | um CSV por tabela (separador `;`, datas em dd/mm/aaaa) |

## **Como Executar as Consultas**
1. **Pré-requisitos**: MySQL 8.0 instalado (com o MySQL Workbench, se preferir).
2. **Pasta de importação**: rode `SHOW VARIABLES LIKE 'secure_file_priv';` para ver a pasta que o MySQL libera para importação (no Windows costuma ser `C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/`) e copie para ela os 8 arquivos da pasta `dados/`. Se a sua pasta for outra, troque o caminho nos `LOAD DATA` do `criar_banco.sql`.
3. **Banco de Dados**: rode o `criar_banco.sql`. A última consulta dele mostra quantas linhas entraram em cada tabela: Categories 8, Customers 91, Employees 9, Shippers 3, Suppliers 29, Products 77, Orders 830, OrderDetails 2155.
4. **Consultas SQL**: rode o `consultas.sql` (ou uma consulta de cada vez).

### Exemplo de Execução de Consulta:

```sql
SELECT CustomerName, ContactName
FROM Customers
WHERE Country = 'Germany';
```

## **Resultados**

| # | Pergunta | Resultado |
|---|---|---|
| 1 | Clientes na Alemanha | 11 clientes (Alfreds Futterkiste, Blauer See Delikatessen…) |
| 2 | Produtos de 'Beverages' | 12 produtos; o mais caro é Côte de Blaye (263,50) |
| 3 | Funcionário 4 | Margaret Peacock, nascida em 19/09/1958 |
| 4 | Clientes por país | 21 países; USA 13, France 11, Germany 11, Brazil 9 |
| 5 | Fornecedores de 'Seafood' | 8 fornecedores |
| 6 | Produto mais caro e mais barato | Côte de Blaye (263,50) e Geitost (2,50) |
| 7 | Pedidos por transportadora | United Package 326, Federal Shipping 255, Speedy Express 249 |
| 8 | Média de produtos por pedido | 61,83 unidades |
| 9 | Pedidos por funcionário | Margaret Peacock lidera com 156 |
| 10 | Pedidos em julho de 1996 | 22 |
| 11 | Mais de 3 pedidos em dez/1997 | Ernst Handel (5 pedidos) |
| 12 | Produtos com menos de 50 vendidos | nenhum: o que menos vendeu foi Mishi Kobe Niku, com 95 |
| 13 | Fornecedores do Japão em 'Seafood' | Tokyo Traders e Mayumi's |
| 14 | Receita do pedido 10248 | 566,00 |
| 15 | Fluentes em francês com clientes de Londres | Andrew Fuller, Steven Buchanan, Michael Suyama, Laura Callahan, Anne Dodsworth |

## **Observações**
- Os CSVs foram salvos no Windows, com fim de linha `\r\n`. Por isso os `LOAD DATA` usam `LINES TERMINATED BY '\r\n'`: com `'\n'`, o `\r` fica grudado na última coluna (por exemplo, o preço vira `18.00\r`) e a carga dá erro ou grava o valor errado.
- As datas dos CSVs estão em dd/mm/aaaa e são convertidas com `STR_TO_DATE(..., '%d/%m/%Y')`.
- Na tabela Suppliers, o fornecedor 1 (Exotic Liquid) está com a cidade "Londona". Isso não afeta a pergunta 15, que usa a cidade do cliente.
