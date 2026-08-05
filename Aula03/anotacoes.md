## SGBD
Instalar e configurar o SGBD PostgreSQL.

Comando para instalar o SGBD:
 
 > Comando usado para instalação.
 ```bash
 sudo apt install -y postgresql
 ```
 > Obs: O comando sudo, no nosso caso, pode ser omitido pois já somos root.
 ----
Realizando a verificação no SGBD:
```bash
pg_lsclusters
```
---
Para realizar o acesso ao SGBD **SEM SENHA**, utilizar o comando:
```bash
sudo -u postgres psql
```
> Com esse comando o acesso é feito sem senha, pois o Linux já provou quem você é (root). Autenticação PEER.
---
Para primeiro acesso, alterei a senha
```sql
ALTER USER postgres PASSWORD 'Jul14@2504';
```
> O retorno correto, é `ALTER ROLE`.
---
Para sair do postgres, comando `\q` (igual o \quit de vários jogos).

```mermaid
graph LR
A[sudo - u postgres psql]--<b>Autenticação</b>-->B[Só funciona entrando dentro do próprio LINUX Ubuntu, Debian]
```
```mermaid
graph LR
A[sudo psql -h 127.0.0.1 -U postgres]--<b>Autenticação</b>-->B[Funciona em qualquer máquina, mas irá exigir senha para logar]
```
>`No segundo comando, o h é minúsculo e o U é maiúsculo`.

## Configurações de Serviço
>Caminho padrão para as configurações do `POSTGRESQL`.

![alt text](image.png)
 
**Primeira configuração:**
```bash
sudo nano postgresql.conf
```
CTRL + W para buscar a linha do listen_adresses e descontamentos, alterando para `*`.

Se ficar localhost, somente o meu PC pode acessar

 >para o servidor deve "escutar" suas conexões, abrir o nano para remover a `#`

**Segunda configuração:**
```bash
sudo nano pg_hba.conf
```
Nas últimas linhas, adicionei
>`host all all 10.87.83.0/24 scram-sha-256`

![alt text](image-1.png)

---
Para criar um banco de dados, usamos o comando:
```sql
CREATE DATABASE lojamax;
```
Para vizualizar os bancos:
```Bash
\l
```
Para sair:
```Bash
q
```
---