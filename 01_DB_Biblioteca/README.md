# Projeto DB_Biblioteca - Modelagem, Consultas e Administração (T-SQL)

Projeto prático desenvolvido em **SQL Server (T-SQL)** cobrindo todo o ciclo de vida de um banco de dados relacional: desde a modelagem e criação da estrutura (DDL), inserção e manipulação de dados (DML), consultas analíticas com junções e agregações (DQL), até rotinas de administração de banco de dados (DBA) como Backup, Restore com tratamento de concorrência de sessão e checagem de integridade.

---

## Tecnologias e Conceitos Utilizados

* **SGBD:** Microsoft SQL Server
* **Linguagem:** T-SQL (Transact-SQL)
* **DDL:** `CREATE DATABASE`, `CREATE TABLE`, `ALTER TABLE`, `ADD CONSTRAINT` (Chaves Primárias e Estrangeiras)
* **DML / DQL:** `INSERT INTO`, `SELECT`, `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, `SUM`, `COUNT`, Subconsultas (Derived Tables)
* **DBA:** `SET RECOVERY FULL`, `BACKUP DATABASE`, `RESTORE DATABASE ... WITH MOVE`, `DBCC CHECKDB`

---

## Estrutura do Projeto

* `01_estrutura_e_dados.sql`: DDL para criação do banco, tabelas, relacionamentos (FKs) e carga inicial dos dados (DML).
* `02_consultas_e_analises.sql`: DQL com relatórios usando junções de tabelas, agrupamentos e consultas derivadas.
* `03_backup_e_restore.sql`: Scripts de DBA para rotinas de backup, restore em ambiente dev e verificação de consistência do banco.

---

## 1. Modelagem e Estrutura do Banco (DDL)

O modelo consiste em três tabelas relacionais principais:
* **Alunos:** Cadastro dos usuários da biblioteca.
* **Livros:** Acervo de livros disponíveis.
* **Emprestimos:** Tabela relacional intermediária que registra os eventos de empréstimos, vinculando alunos e livros com controle de taxas e datas.

