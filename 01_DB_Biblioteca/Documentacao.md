# Documentação de Normalização do Banco de Dados: Biblioteca

## 1. Visão Geral do Projeto
Este projeto documenta o processo de normalização de dados legados do sistema de **Biblioteca** (tabela denormalizada `Biblioteca_Bruta`) para uma estrutura relacional na **Terceira Forma Normal (3FN)** utilizando o **SQL Server (T-SQL)**.

---

## 2. Cenário Inicial: Tabela Denormalizada (`Biblioteca_Bruta`)
Os dados originais eram armazenados de forma "plana" (desnormalizada) em uma única tabela, gerando duplicação de informações cadastrais e utilizando tipos de dados genéricos (`VARCHAR`) para datas e valores monetários.

```sql
CREATE TABLE Biblioteca_Bruta (
    Id INT IDENTITY(1,1),
    NomeUsuario VARCHAR(100),
    CPFUsuario VARCHAR(20),
    TituloLivro VARCHAR(100),
    CategoriaLivro VARCHAR(50),
    DataEmprestimoTexto VARCHAR(20),
    ValorMultaTexto VARCHAR(20)
);