use DB_Biblioteca;
go

select a.Nome,
	   l.Titulo,
	   e.Data_Emprestimo 
	   from Emprestimos as e 
left join Livros as l on e.idLivros = l.idLivros
left join Alunos as a on e.idAlunos = a.idAlunos;

select a.Nome,
	   l.Titulo 
	   from Alunos as a
left join Emprestimos as e on a.idAlunos = e.idAlunos
left join Livros as l on e.idLivros = l.idLivros ;

select a.Nome, sum(e.Taxa) as Total_Taxa,
	   count(e.id) as Quantidade_Livros 
	   from Alunos as a
join Emprestimos as e on a.idAlunos = e.idAlunos
group by a.Nome;