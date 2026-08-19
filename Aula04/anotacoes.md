### Aula 04 - Conteúdo 12.08.2026
//A criação do banco de dados (cidades) está após as orientações dadas na aula.

Comando para apagar um banco de dados:

```sql
DROP DATABASE lojamax;
```
---
O objetivo é criar uma loja para aprender os principais comandos SQL.

```mermaid
erDiagram
    PRODUTOS {
        int id PK "Gerado automaticamente"
        varchar nome"Nome do Produto"
        numeric preço "Preço em reais"
        int estoque "Unidades disponíveis"
    }
```

Para criar a tabela, utlizamos os comandos abaixo:
```sql
CREATE TABLE produtos (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR (50) NOT NULL,
    preco NUMERIC (10,2) NOT NULL,
    estoque INT NOT NULL DEFAULT 0
);
```
Para inserir dados na tabela, utilizei os comandos abaixo:
```sql
INSERT INTO produtos (nome,preco,estoque)
VALUES('Iphone 17','10000.00','15');
``` 
// Agora os passos da criação do BCD
---
## Criação do Banco de Dados - cidades
1- Inicialmente utilizei o MOBA para a criação do banco de dados (cidades), com o comando:
```sql
CREATE DATABASE cidades
```
2- Logo, Conferi se havia criado com o comando:
```bash
\l
```
![alt text](image.png)

>*Linha de comando usada no MOBA*
----
3- Após isso abri o VSCODE, entrei no novo banco de dados e criei uma nova query.

4- Primeiramente, criei a tabela, com as informações de ID, nome e população. Para a criação dessa tabela, os parâmetros adotados foram:

```sql
CREATE TABLE produtos (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cidade VARCHAR (30) NOT NULL,
    populacao INT NOT NULL
 );
```

![alt text](image-7.png)
Imagem:

![alt text](image-1.png)
---
5- Depois fiz as pesquisas das cidades e coletei as informações e coloquei na tabela.
```sql
 INSERT INTO maiorescidades(cidade,populacao)
 VALUES 
    ('Jacarta','40000000'),
    ('Tóquio','35000000'),
    ('Nova Delhi','33000000'),
     ('Xangai','29000000'),
    ('Dhaka','23000000'),
     ('São Paulo','22000000');
```

Imagem:

![alt text](image-3.png)
---
6- E o último passo foi adicionar todas as informações na tabela
```sql
---SELECT * FROM maiorescidades;
```
Imagem 

![alt text](image-5.png)
----
7- E o resultado final foi: 

![alt text](image-4.png)
---