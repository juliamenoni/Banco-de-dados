### Aula 08 BCD

Orientações sobre analíse de dados - **09/09/2026**
> A atividade pode ser encontrada logo após a explicação dos novos comandos, ensinados na aula.
---
> Fazer contagem de linhas:
```sql
SELECT COUNT (*) 
FROM produtos;
```
> Fazer a contagem e renomear a tabela:
```sql
SELECT COUNT(*) AS total_registros
FROM produtos; 
```
>Aplicar filtros nas colunas
 
 Maior que:
```sql
SELECT COUNT(*) AS produtos_baixo_estoque
FROM produtos
WHERE estoque > 10;
```
> Selecionar os produtos perifericos:
```sql
SELECT COUNT (*) AS total_perifericos
FROM produtos
WHERE categoria = 'Perifericos';
```

> COUNT (*) --> já é uma função

> Para Exibir o maior valor:
```sql
SELECT MAX(preco) AS maior_preco
FROM produtos;
```
> Se você quiser saber o NOME do produto de maior valor:
```sql
SELECT nome,preco FROM produtos 
ORDER BY preco DESC;
```

> Para Exibir o menor valor:
```sql
SELECT MIN (preco) AS menor_valor
FROM produtos;
```
> Para obter a média de uma coluna:
```sql
SELECT AVG(preco) AS media_preco
FROM produtos 
```
> Para limitar casas decimais da média:
```sql
SELECT ROUND (AVG(preco),2) AS media_correta
FROM produtos 
```
> Selecionar/Exibir o Preço (em apenas UMA consulta) MAX e o preço MIN:
```sql
SELECT
MAX(preco) AS maior_preco,
MIN(preco) AS menor_preco,
ROUND (AVG(preco),2) AS media 
FROM produtos;
```
> Amostragem de dados (MAX,MIN, Média e Soma de estoque) 
```sql
SELECT
MAX(preco) AS maior_preco,
MIN(preco) AS menor_preco,
ROUND (AVG(preco),2) AS media,
SUM(estoque) AS total_produtos
FROM produtos;
```
> Somar o total de faturamento da nossa loja terabyte:
```sql
SELECT SUM(preco * estoque) AS total_faturamento_por_produto
FROM produtos;
```
---
## Atividade prática 07 - Análise de Dados 
> Processo de realização da atividade 07
* Primeiramente utilizei o BCD e a tabela que já havia criado anteriormente **(Terabyte e Produtos)**, e fiz a insersão dos dados disponibilizados pelo Professor Platini.

--- 
## PARTE A

>A1 => Liste o nome e o preço de todos os produtos da categoria Monitores.

Para fazer essa analíse foi utilizado o comando:

```sql
SELECT (nome,preco) AS modelo_monitores
FROM produtos
WHERE categoria = 'Monitores';
```

e o resultado foi:

![alt text](image.png)

*(Amostragem dos dados na imagem 1-35, mas foi realizado com todos os dados inseridos na tabela)*

---
>A2 => Liste todos os produtos com estoque menor que 5 unidades, mostrando nome, categoria e estoque.
Para a realização dessa parte, utilizei o comando:
```sql
SELECT nome,categoria,estoque
FROM produtos
WHERE estoque < 5;
```
e o resultado foi: 

![alt text](image-3.png)

*(Amostragem dos dados na imagem 1-35, mas foi realizado com todos os dados inseridos na tabela)*

---
>A3 => Liste os 10 produtos mais caros da loja (nome e preço), do mais caro para o mais barato.

Para mostrar os dados que foram pedidos na A3, utilizei o comando SQL: 
```sql 
SELECT nome,preco FROM produtos 
ORDER BY preco DESC;
```
e o resultado foi:

![alt text](image-1.png)

*(Amostragem dos dados na imagem 1-35, mas foi realizado com todos os dados inseridos na tabela)*

--- 
>A4 => Liste os produtos da marca Logitech, ordenados por preço crescente.

Para realizar essa parte, usei o comando:
```sql
SELECT (nome,preco) AS produtos_logitech
FROM produtos
WHERE marca = 'Logitech'
ORDER BY preco;
```
e o resultado foi:

![alt text](image-2.png)
---
>A5 => Liste os produtos com preço entre R$ 100,00 e R$ 500,00, mostrando nome e preço.

```sql 
SELECT nome,preco
FROM produtos
WHERE preco BETWEEN 100 AND 500;
```
e o resultado foi:

![alt text](image-4.png)

*(Amostragem dos dados na imagem 1-35, mas foi realizado com todos os dados inseridos na tabela)*

---

# PARTE B 
>B1 =>  Quantos produtos existem cadastrados na loja? Dê ao resultado o nome total_de_produtos.

O comando usado para ver quanto de produtos cadastrados na loja foi: 
```sql
SELECT COUNT(*) AS total_de_registros
FROM produtos; 
```

e resultado foi:

![alt text](image-5.png)

**1000 produtos cadastrados**

---
> B2 => Quantos produtos estão com estoque abaixo de 10 unidades? Nomeie a coluna como produtos_em_falta.

Para amostragem dos produtos abaixo de 10 uni. no estoque
```sql
SELECT COUNT(*) AS produtos_em_falta
FROM produtos
WHERE estoque < 10;
```
e o resultado foi:

![alt text](image-6.png)

**265 produtos em falta, ou seja, com o estoque menor que 10** 

--- 
>B3 => Qual o maior e o menor preço da loja? Traga os dois na mesma consulta, com os nomes maior_preco e menor_preco.

Para a amostragem do maior e menor valor da loja, utilizei o comando:
```sql
SELECT
MAX(preco) AS maior_preco,
MIN(preco) AS menor_preco
FROM produtos;
```
e o resultado foi:

![alt text](image-7.png)

----
>B4 =>  Qual o preço médio dos produtos da categoria Notebooks, arredondado para 2 casas decimais?

Para exibir a média dos valores dos notebooks da loja, usei o comando
```sql
SELECT ROUND (AVG(preco),2) AS media_notebooks
FROM produtos
WHERE categoria = 'Notebooks';
```
e o resultado obtido foi:

![alt text](image-8.png)

(Valor médio dos valores dos produtos da categoria `notebooks`)

---
>B5 => Quantas peças a loja tem no total, somando o estoque de todos os produtos? Nomeie como total_de_pecas.
 
 Para somar quantas peças a loja possui, incluindo o estoque de todos os produtos o comando utilizado foi:
 ```sql
 SELECT SUM (estoque) AS total_de_pecas
FROM produtos;
```
e o resultado foi: 

![alt text](image-9.png)

*A soma geral de todos os estoques dos produtos cadastados*

----

# PARTE C
> C1 => Monte um painel resumo em uma única consulta, retornando de uma vez: quantidade de produtos, preço médio (2 casas decimais), maior preço, menor preço e total de peças em estoque. Todas as colunas devem ter nomes compreensíveis para o gerente.

Para exibir esse painel pedido no bloco C1, o comando utilizado foi:
```sql
SELECT
COUNT (*) quantidade_de_produtos,
ROUND (AVG(preco),2) AS media,
MAX(preco) AS maior_preco,
MIN(preco) AS menor_preco,
SUM(estoque) AS total_produtos
FROM produtos;
```

e o resultado do painel foi: 

![alt text](image-10.png)

**A amostragem do painel é de quantidade, média de valores, maior preço, menor preço e o total de todos os produtos.**

---

>C2 => O valor imobilizado de um produto não está gravado na tabela: ele precisa ser calculado (preço x estoque). Crie a coluna calculada valor_em_estoque e mostre os 5 produtos com maior valor imobilizado, exibindo nome, preço, estoque e o valor calculado.

O comando utilizado foi: 
```sql
SELECT nome, preco, estoque,
(preco * estoque) AS valor_em_estoque
FROM produtos
ORDER BY valor_em_estoque DESC
LIMIT 5;
```
e resultado foi: 

![alt text](image-12.png)

---

>C3 => Compare o resultado de C2 com o produto mais caro que apareceu em A3. É o mesmo item? Escreva duas linhas explicando o que essa comparação revela sobre o estoque da loja.

**Resposta:** Não, eles são itens distintos. Essa análise demonstra que o valor total investido no estoque é determinado tanto pelo preço unitário quanto pela quantidade em mãos, tirando a ideia de que o produto de maior valor é sempre o mais representativo.

----