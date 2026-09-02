### Aula 05
> Orientações da Aula 05 de BCD e a atividade se encontra abaixo da explicação

Para filtrar colunas, utilizamos o comando:

```sql
SELECT cidades,populacoes FROM maiorescidades;
```
Para filtro de registros, utilizamos o comando 

```sql
SELECT * FROM maiorescidades WHERE estoque <10;
```
Para ordenar os dados 
```sql
SELECT cidade,populacao FROM maiorescidades
ORDER BY populacao DESC;
```
---
**UPTADE**: Update ou Delete sem o `Where` atinge **TODAS* das linhas! (Não existe CTRL+Z)

Fluxo seguro (sempre):
```mermaid
flowchart LR
    A["SELECT com o WHERE"] --> B{"Retornou a linha certa?"}
    B --NÃO--> A
    B --SIM--> C["Update ou Delete com o mesmo WHERE"]
    C --> D["SELECT para conferir"]
```
Também é possível realizar cálculos:
**UPDATE**
```sql
UPDATE maiorescidades
SET populacao = populacao - 10500
WHERE cidade = 'Tóquio';
```
**DELETE**
Para apagar registros 
```sql
DELETE FROM maiorescidades
WHERE cidade= 'Tóquio'
```
---
### Aula 05 CRUD - Turma 02 
>CRUD COMPLETO.

Primeiramente, criei o meu Banco de Dados (streaming) no MOBA, utilizando o comando:
```sql
CREATE DATABASE streaming
```
Após isso verifiquei se o meu Banco de Dados havia sido criado, usei o comando:
```bash
\l
```

![alt text](image.png)


**Verificação da criação do meu BCD:**

![alt text](image-2.png)


Logo, entrei no VSCODE para fazer a conexão com o BCD criado anteriormente, loguei no meu IP, Usuário, Porta e assim, a conexão foi feita com sucesso.

![alt text](BCD03-1.png)

Então comecei o processo de criação da Tabela, com o comando apresentado abaixo, foi possível criar a tabela usada na atividade.
```sql
CREATE TABLE streaming(
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR (30) NOT NULL,
    duracao INT NOT NULL,
    nota INT NOT NULL 
);
```

Após isso comecei o processo de selecionar e Adicionar os filmes, a duração (em minutos) e a sua nota.

>O site utilizado para fazer essa consulta foi: **https://www.rottentomatoes.com/**

O comando utilizado foi:
```sql
SELECT * FROM streaming
    INSERT INTO streaming (nome,duracao,nota)
 VALUES 
('Harry Potter 1',152, 8),
('De Volta para o Futuro',116, 8),
('Vingadores Ultimato',181, 8),
('Homem-Aranha 3',148, 8),
('Seven',127, 9),
('Misery - Louca Obsessão',107, 8),
('Tempo de Matar',149, 8),
('Animais Fantásticos 2',142, 6),
('Matrix',136, 9),
('Vingadores',149, 8),
('Devoradores de Estrelas',156, 8),
('Tropa de Elite',115, 8),
('Todos Menos Você',103, 6),
('How I Met Your Mother',4576, 8),
('Modern Family',5378, 8),
('O Verão Que Mudou Minha Vida', 1275, 7.2),
('Liv e Maddie', 1860, 6.4),
('Off Campus', 405, 8.2),
('Brooklyn Nine-Nine',3366, 8),
('Mulan',87, 8),
('Cinderela',74,7),
('Bela Adormecida',75, 7),
('A Bela e a Fera',129, 7),
('A Pequena Sereia',83, 8),
('A Princesa e o Sapo',97, 7),
('Enrplados',100, 8),
('Casamento Sangrento',95, 7),
('O Poderoso Chefão', 175, 9),
('Stand by Me', 89, 9),
('O Poderoso Chefão 2', 202, 9);
```
Imagem da Tabela:

![alt text](image-7.png)

Após isso foi feita os filtros dos filmes e suas notas.

O comando Utilizado foi:
```sql
SELECT nome,nota
FROM streaming;
```
E o resultado da tabela foi: 

![alt text](image-8.png)

Logo isso, atualizei a nota de 5 filmes diferentes, o comando usado foi:

```sql
UPDATE streaming 
SET nota = 10
WHERE nome = 'Seven';

UPDATE streaming 
SET nota = 10
WHERE nome = 'Mulan';

UPDATE streaming 
SET nota = 10
WHERE nome = 'Cinderela';

UPDATE streaming 
SET nota = 10
WHERE nome = 'Off Campus';

UPDATE streaming 
SET nota = 10
WHERE nome = 'Matrix';
```
E o resultado exibido na Tabela foi: 

![alt text](image-4.png)

Então, após essas modificações, foi orientado que apagasse 5 filmes com as notas mais baixas, o comando utilizado foi: 

```sql
DELETE FROM streaming WHERE nome = 'Liv e Maddie';
DELETE FROM streaming WHERE nome = 'Animais Fantásticos 2';
DELETE FROM streaming WHERE nome = 'O Verão Que Mudou Minha Vida';
DELETE FROM streaming WHERE nome = 'Bela Adormecida';
DELETE FROM streaming WHERE nome = 'A Bela e a Fera';
```
 E o resultado foi:
 
 ![alt text](image-5.png)

 ---