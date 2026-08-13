use master ;
go  
    alter database DB_Biblioteca set recovery full;
go 	
	backup database DB_Biblioteca 
	to disk = 'C:\Backups\DB_Biblioteca.bak'
	with init,name = 'Backup do Banco de dados da biblioteca';
	go

	restore filelistonly 
	from disk = 'C:\Backups\DB_Biblioteca.bak'; 
	go


	restore database DB_Biblioteca
	from disk = 'C:\Backups\DB_Biblioteca.bak'
	with 
	move 'DB_Biblioteca' to 'C:\Backups\DB_Biblioteca_Dev.mdf',
	move 'DB_Biblioteca_log' to 'C:\Backups\DB_Biblioteca_Dev_log.ldf',
	replace;
	go 


	dbcc checkdb ('DB_Biblioteca');