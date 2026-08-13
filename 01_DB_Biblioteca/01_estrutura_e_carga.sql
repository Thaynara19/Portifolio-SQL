use master;
go 

 create database DB_Biblioteca;
 go 
	use DB_Biblioteca;
	go 
	create table Livros (
		idLivros int primary key identity(1,1),
		Titulo varchar(100) not null,
		Autor varchar(100),
		Ano_Publicacao int,
		Preco decimal (10,2)
		);
	go 

	create table Alunos (
		idAlunos int primary key identity(1,1),
		Nome varchar(100) not null,
		Cidade varchar(50)
		);
	go 
		
	create table  Emprestimos(
		id int primary key identity(1,1),
		Data_Emprestimo datetime,
		Taxa decimal(10,2)
		);
	go

	insert into Alunos (Nome,Cidade) values
	('Ana','Bahia'),
	('Carlos','Fortaleza'),
	('José','Ceara'),
	('Cida','Alagoas');
	go 

	insert into Livros (Titulo,Autor,Ano_Publicacao,Preco) values
	('SQL para Leigos', 'Allen G. Taylor', 2019, 89.90),
    ('Python Fluente', 'Luciano Ramalho', 2022, 125.50),
	('Projeto de Banco de Dados', 'Carlos A. Heuser', 2009, 65.00),
	('Entendendo Algoritmos', 'Aditya Y. Bhargava', 2017, 72.00);
	go 

		alter table Emprestimos 
		add idAlunos int ;
		go 

		alter table Emprestimos
		add constraint FK_Emprestimo_Alunos 
		foreign key (idAlunos) references Alunos(idAlunos);
		go 
		
	
		alter table Emprestimos 
		add idLivros int ;
		go 

		alter table Emprestimos 
		add constraint FK_Emprestimos_Livros 
		foreign key (idLivros) references Livros(idLivros);
		go 

	insert into Emprestimos (idAlunos,idLivros,Data_Emprestimo,Taxa) values 
	(1,2,getdate(),30.00),
	(2,1,getdate(),12.00),
	(3,3,getdate(),500.00);