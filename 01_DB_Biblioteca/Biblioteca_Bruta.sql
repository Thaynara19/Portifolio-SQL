--CREATE DATABASE BibliotecaProjeto;
-- GO
USE BibliotecaProjeto;
GO

-- 2. Tabela bruta bagunçada
/*CREATE TABLE Biblioteca_Bruta (
    Id INT IDENTITY(1,1),
    NomeUsuario VARCHAR(100),
    CPFUsuario VARCHAR(20),
    TituloLivro VARCHAR(100),
    CategoriaLivro VARCHAR(50),
    DataEmprestimoTexto VARCHAR(20),
    ValorMultaTexto VARCHAR(20)
);
GO

-- 3. Inserindo dados com inconsistências
INSERT INTO Biblioteca_Bruta (NomeUsuario, CPFUsuario, TituloLivro, CategoriaLivro, DataEmprestimoTexto, ValorMultaTexto)
VALUES 
('Maria Silva', '123.456.789-00', 'Dom Casmurro', 'Literatura', '2026-08-01', '0.00'),
('João Pereira', '987.654.321-11', 'O Hobbit', 'Fantasia', '2026-08-05', '15.50'),
('Maria Silva', '123.456.789-00', '1984', 'Ficcao', '2026-08-10', '5.00');
     
    create table Usuarios (
        id int primary key identity (1,1),
        Nome varchar (100) not null, 
        CPF char(14) unique not null
    );

    create table Livros (
        id int primary key identity(1,1),
        Titulo varchar(100) not null,
        Categoria varchar(50) not null
    );

    create table Emprestimos (
        id int primary key identity(1,1),
        Usuarioid int not null foreign key references Usuarios(id),
        Livroid int not null foreign key references Livros(id),
        DataEmprestimos date not null,
        ValorMulta decimal(10,2)
    );

        insert into Emprestimos(Usuarioid,Livroid,DataEmprestimos,ValorMulta)
        select 
            u.id as Usuarioid,
            l.id as Livroid,
            cast (b.DataEmprestimoTexto  as date) as DataEmprestimos,
            cast (b.ValorMultaTexto as int ) as ValorMulta
        from Biblioteca_Bruta b  
        join Usuarios u on b.CPFUsuario = u.CPF
        JOIN Livros l on b.TituloLivro = l.Titulo;*/

SELECT 
    e.Id AS CodEmprestimo,
    u.Nome AS NomeUsuario,
    u.CPF,
    l.Titulo AS TituloLivro,
    l.Categoria,
    e.DataEmprestimos,
    e.ValorMulta
FROM Emprestimos e
INNER JOIN Usuarios u ON e.UsuarioId = u.Id
INNER JOIN Livros l ON e.LivroId = l.Id;
