## Banco de dados - Aula 06
> Orientações da Aula 06 de BCD e a atividade se encontra abaixo da explicação

```sql
Criação da tabela:
CREATE TABLE produtos(
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR (50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INTEGER NOT NULL
);
```
Insersão dos dados na tabela:
```sql
INSERT INTO produtos (nome, categoria, preco, estoque) VALUES
('Mouse Óptico USB', 'Periféricos', 50.00, 120),
('Mouse Sem Fio', 'Periféricos', 89.90, 85),
('Mouse Gamer RGB', 'Periféricos', 249.00, 32),
('Teclado ABNT2 USB', 'Periféricos', 120.00, 64),
('Teclado Mecânico Gamer', 'Periféricos', 459.00, 18),
('Teclado Sem Fio Slim', 'Periféricos', 199.00, 40),
('Mousepad Grande', 'Periféricos', 45.00, 150),
('Suporte Ergonômico Notebook', 'Periféricos', 135.00, 28),
('Hub USB 4 Portas', 'Periféricos', 79.00, 95),
('Adaptador USB-C HDMI', 'Periféricos', 159.00, 47),

('Monitor 21,5 Full HD', 'Monitores', 750.00, 22),
('Monitor 24 Full HD IPS', 'Monitores', 950.00, 19),
('Monitor 27 QHD', 'Monitores', 1890.00, 8),
('Monitor 32 4K', 'Monitores', 2790.00, 4),
('Monitor Gamer 144Hz', 'Monitores', 1650.00, 11),
('Suporte Articulado Monitor', 'Monitores', 289.00, 26),

('Notebook Básico 8GB', 'Notebooks', 2890.00, 14),
('Notebook Intermediário 16GB', 'Notebooks', 4500.00, 9),
('Notebook Gamer RTX', 'Notebooks', 7990.00, 3),
('Notebook Ultrafino 14', 'Notebooks', 5300.00, 6),
('Chromebook 11', 'Notebooks', 1790.00, 17),
('Carregador Universal 65W', 'Notebooks', 189.00, 58),

('Impressora Laser Mono', 'Impressão', 800.00, 12),
('Impressora Multifuncional', 'Impressão', 1250.00, 7),
('Impressora Tanque de Tinta', 'Impressão', 1090.00, 10),
('Toner Compatível Preto', 'Impressão', 145.00, 72),
('Cartucho Colorido', 'Impressão', 98.00, 88),
('Papel A4 500 folhas', 'Impressão', 29.90, 240),
('Scanner de Mesa', 'Impressão', 690.00, 5),

('Roteador Wi-Fi 5 Dual Band', 'Redes', 249.00, 35),
('Roteador Wi-Fi 6 AX1500', 'Redes', 459.00, 16),
('Switch 8 Portas Gigabit', 'Redes', 329.00, 21),
('Cabo de Rede Cat6 5m', 'Redes', 35.00, 180),
('Repetidor de Sinal Wi-Fi', 'Redes', 139.00, 54),
('Placa de Rede USB Wi-Fi', 'Redes', 89.00, 66),
('Nobreak 1500VA', 'Redes', 980.00, 6),

('SSD 480GB SATA', 'Armazenamento', 289.00, 45),
('SSD 1TB NVMe', 'Armazenamento', 549.00, 24),
('SSD 2TB NVMe', 'Armazenamento',1090.00, 9),
('HD Externo 1TB', 'Armazenamento', 379.00, 31),
('HD Externo 2TB', 'Armazenamento', 549.00, 15),
('Pen Drive 64GB', 'Armazenamento', 49.90, 200),
('Pen Drive 128GB', 'Armazenamento', 79.90, 110),
('Cartão de Memória 128GB', 'Armazenamento', 99.00, 76),

('Headset Gamer com Microfone', 'Áudio', 250.00, 38),
('Headset Bluetooth', 'Áudio', 329.00, 27),
('Caixa de Som Bluetooth', 'Áudio', 189.00, 49),
('Fone Intra-Auricular', 'Áudio', 69.90, 130),
('Microfone Condensador USB', 'Áudio', 449.00, 13),
('Webcam Full HD 1080p', 'Áudio', 180.00, 41);
```
> Para verificar a quantidade de linhas da tabela:
```sql
SELECT COUNT(*) FROM produtos;
```
---
> Filtro de colunas e limitação de saídas:
```sql
SELECT nome, preco FROM produtos LIMIT 10;
```
---
> Para verificar a quantidade e tipos diferentes de categorias:
```sql
SELECT DISTINCT categoria FROM produtos ORDER BY categoria;
```
- `ORDER BY` serve para organizar os dados em ordem alfabética.
---
> Filtro de colunas e categorias (filtro combinado):
```sql
SELECT nome,preco,estoque
FROM produtos
WHERE categoria = 'Monitores';
```
---
> Filtrando produtos que custam mais do que R$1000,00:
```sql
SELECT nome, preco
FROM produtos
WHERE preco <= 1000;
```
---
> Para faixas de preços:
```sql
SELECT nome,preco
FROM produtos
WHERE preco >= 0 AND preco <= 500;
```
OU
```sql
SELECT nome,preco
FROM produtos
WHERE preco BETWEEN 0 AND 500;
```
---
> Utilizando o comando `OR` para filtrar duas categorias:
```sql
SELECT nome, preco
FROM produtos
WHERE categoria = 'Monitores' OR categoria = 'Notebooks';
```
---
> Para consultas desconsiderando letras maiúsculas:
```sql
SELECT nome, preco
FROM produtos
WHERE nome ILIKE 'monitor%';
```
- `nome ILIKE 'monitor%'`: Compara o campo ***nome*** de forma **case-insensitive** (sem diferenciar maiúsculas de minúsculas). O símbolo `%` no final significa "qualquer texto após a palavra monitor".
---

## Atividade 06 - Análise de Dados (Livraria)
**Objetivo:**
Nesta atividade, foi criado um banco de dados para armazenar informações sobre livros, como nome, autor, preço, gênero, estoque e ano de publicação.

>Primeiramente, foi criada o BCD (pelo MOBA ) e a tabela livraria (pelo VSCODE) com as colunas necessárias para armazenar os dados dos livros.

![alt text](BCD01.png)

![alt text](image.png)

**Comando utilizado para a criação da tabela:**
```sql
CREATE TABLE livraria(
   id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR (50) NOT NULL,
    autor VARCHAR (50) NOT NULL,
    preco DECIMAL (10,2) NOT NULL,
    genero VARCHAR (50) NOT NULL,
    estoque INT NOT NULL,
    ano_publicacao INT NOT NULL
);
```
**Colunas feitas:**
* id;
* nome;
* autor;
* preco;
* genero;
* estoque;
* ano_publicacao.

**Reconhecimento da base:**
Nesta primeira parte, foram realizadas consultas simples para conhecer melhor os dados presentes na tabela.


>**Dados inseridos** *(Amostragem 1-22, mas foram realizados com 200 livros)*

![alt text](image-7.png)

---
### Bloco 1 
---
**1. Exibir os 10 primeiros registros** 
```sql
SELECT * FROM livraria LIMIT 10;
```
![alt text](image-1.png)
---
**2. Selecionar colunas específicas**
```sql
SELECT nome, autor, preco FROM livraria;
```
![alt text](image-2.png)
---
**3. Listar gêneros distintos**
```sql
SELECT DISTINCT genero FROM livraria ORDER BY genero;
```
![alt text](image-3.png)
---
**4. Identificar autores diferentes**
```sql
SELECT DISTINCT autor FROM livraria;
```
![alt text](image-4.png)
---
**5. Encontrar os livros mais caros**
```sql
SELECT nome, preco FROM livraria
ORDER BY preco DESC
LIMIT 5;
```
![alt text](image-5.png)
---
**6. Encontrar os livros com menor estoque**
```sql
SELECT nome, estoque FROM livraria
ORDER BY estoque ASC
LIMIT 5;
``` 
![alt text](image-6.png)
--
### Bloco 2
---

**7. Filtrar livros por gênero**
```sql
SELECT nome, estoque
FROM livraria
WHERE genero = 'Técnico';
```
![alt text](image-8.png)
---
**8. Livros acima de R$ 200,00:**
```sql
SELECT nome, preco
FROM livraria
WHERE preco > 200;
```
![alt text](image-9.png)
---
**9. Livros entre R$ 40,00 e R$ 70,00:**
```sql
SELECT nome, preco
FROM livraria
WHERE preco BETWEEN 40 AND 70;
```
![alt text](image-10.png)
---
**10. Livros com estoque baixo:**
```sql
SELECT nome, estoque
FROM livraria
WHERE estoque < 5;
```
![alt text](image-11.png)
---
**11. Livros publicados antes de 1900:**
```sql
SELECT nome, ano_publicacao
FROM livraria
WHERE ano_publicacao < 1900
ORDER BY ano_publicacao ASC;
```
![alt text](image-12.png)
---
**12. Livros publicados entre 2010 e 2020:**
```sql
SELECT nome, ano_publicacao, genero
FROM livraria
WHERE ano_publicacao BETWEEN 2010 AND 2020;
```
![alt text](image-13.png)

----