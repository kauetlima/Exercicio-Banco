create database Exercicio_Kauet

use Exercicio_Kauet 

CREATE TABLE Pessoa(
RA int not null,
Nome varchar(50) not null,
CPF varchar(11) not null,

constraint pk_RA primary key (RA),
constraint uq_cpf unique (cpf)
);

CREATE TABLE Fone_Pessoa(
RA int not null,
Numero varchar (15) not null,
Tipo varchar (10) not null,

constraint pk_fone primary key (RA,Numero),
constraint fk_fone_pessoa foreign key (RA) references Pessoa(RA)

);

create table Matricula(
Codigo INT not null,
RA INT not null,
Ano VARCHAR (4),
Semestre VARCHAR (4),
Estatus VARCHAR (10) not null,

CONSTRAINT pk_matricula PRIMARY KEY (Codigo),
unique (Ra,Ano,Semestre), 
CONSTRAINT fk_matricula foreign key (RA) references Pessoa(RA)
);


CREATE TABLE Disciplina (
    ID INT NOT NULL,
    Sigla VARCHAR(5) NOT NULL,
    Nome VARCHAR(50) NOT NULL,
    Ementa VARCHAR(50),
    Carga_Horaria INT NOT NULL,

    CONSTRAINT pk_disciplina PRIMARY KEY (Sigla),
);


CREATE TABLE Disciplina_Matricula (
    Codigo INT NOT NULL,
    Sigla VARCHAR(5) NOT NULL,
    Faltas INT,
    Nota1 DECIMAL(10,2),
    Nota2 DECIMAL(10,2),
    SUB DECIMAL(10,2),
    Media DECIMAL(10,2),
    Situacao VARCHAR(15),

    CONSTRAINT pk_disciplina_matricula PRIMARY KEY (Sigla,Codigo),

    CONSTRAINT fk_matricula_disciplina FOREIGN KEY (Codigo) REFERENCES Matricula(Codigo),

    CONSTRAINT fk_disciplina FOREIGN KEY (Sigla) REFERENCES Disciplina(Sigla)
);

--INSERINDO 3 ALUNOS NA TABELA 
INSERT INTO Pessoa (ra,nome,cpf) values (1,'Kauet Boffo De Lima','41003288855');
INSERT INTO Pessoa (ra,nome,cpf) values (2,'Mateon','82649520035');
INSERT INTO Pessoa (ra,nome,cpf) values (3,'Hubuy','01843637057')

--CRIANDO A MATRICULA DOS 3 ALUNOS
insert into Matricula (codigo,ra,ano,semestre,estatus)  values (1, 1,2026,1,'A')
insert into Matricula (codigo,ra,ano,semestre,estatus)  values (2, 2,2026,1,'A')
insert into Matricula (codigo,ra,ano,semestre,estatus)  values (3, 1,2026,2,'A')
insert into Matricula (codigo,ra,ano,semestre,estatus)  values (4, 3,2026,1,'A')

--ADICIONANDO AS 7 DISCIPLINAS DA FACULDADE
insert into Disciplina (ID,Sigla,Nome,Ementa,Carga_horaria) values (1,'MAT','Matemática','',24);
insert into Disciplina (ID,Sigla,Nome,Ementa,Carga_horaria) values (2,'PORT','Portugues','',30);
insert into Disciplina (ID,Sigla,Nome,Ementa,Carga_horaria) values (3,'CIEN','Ciencia','',50);
insert into Disciplina (ID,Sigla,Nome,Ementa,Carga_horaria) values (4,'FIS','Fisica','',58);
insert into Disciplina (ID,Sigla,Nome,Ementa,Carga_horaria) values (5,'GEO','Geografia','',48);
insert into Disciplina (ID,Sigla,Nome,Ementa,Carga_horaria) values (6,'FIL','Folosofia','',46);
insert into Disciplina (ID,Sigla,Nome,Ementa,Carga_horaria) values (7,'HIST','Historia','',69);

--ADICIONANDO TELEFONES PARA AS PESSOAS 
insert into Fone_Pessoa (RA,Numero,Tipo) values (1,'16997159292','Celular');
insert into Fone_Pessoa (RA,Numero,Tipo) values (1,'16997074700','Emergencia');
insert into Fone_Pessoa (RA,Numero,Tipo) values (2,'16997025101','Celular');
insert into Fone_Pessoa (RA,Numero,Tipo) values (3,'997074700','Celular');


--ADICIONANDO A NOTA PARA CADA DISCIPLINAS 

-- Matricula do aluno Kauet (codigo 1)
insert into Disciplina_matricula (Codigo,Sigla,Faltas,Nota1,Nota2,SUB,Media,Situacao) values (1,'MAT',0,10,10,0,10,'APROVADO');
insert into Disciplina_matricula (Codigo,Sigla,Faltas,Nota1,Nota2,SUB,Media,Situacao) values (1,'FIS',0,8,8,0,8,'APROVADO');
insert into Disciplina_matricula (Codigo,Sigla,Faltas,Nota1,Nota2,SUB,Media,Situacao) values (1,'HIST',0,7,10,0,8.5,'APROVADO');

-- Matricula do aluno Mateon (codigo 2)
insert into Disciplina_matricula (Codigo,Sigla,Faltas,Nota1,Nota2,SUB,Media,Situacao) values (2,'GEO',0,5,4,0,4.5,'REPROVADO');
insert into Disciplina_matricula (Codigo,Sigla,Faltas,Nota1,Nota2,SUB,Media,Situacao) values (2,'FIS',0,6,7,0,6.5,'APROVADO');
insert into Disciplina_matricula (Codigo,Sigla,Faltas,Nota1,Nota2,SUB,Media,Situacao) values (2,'MAT',0,10,10,0,10,'APROVADO');

-- Matricula do aluno Hubuy (codigo 3)
insert into Disciplina_matricula (Codigo,Sigla,Faltas,Nota1,Nota2,SUB,Media,Situacao) values (3,'PORT',0,8,8,0,8,'APROVADO');
insert into Disciplina_matricula (Codigo,Sigla,Faltas,Nota1,Nota2,SUB,Media,Situacao) values (3,'CIEN',0,7,10,0,8.5,'APROVADO');
insert into Disciplina_matricula (Codigo,Sigla,Faltas,Nota1,Nota2,SUB,Media,Situacao) values (3,'FIL',0,7,3,0,5,'APROVADO');


select m.codigo, a.nome,a.ra, m.ano, m.semestre, m.estatus from Matricula m join Pessoa a on m.RA = a.Ra

select 
    a.ra,
    a.nome,
    a.cpf,
    m.codigo,
    m.ano,
    m.semestre,
    m.estatus,
    d.sigla,
    d.nome,
    d.carga_horaria,
    dm.faltas,
    dm.nota1,
    dm.nota2,
    dm.sub,
    dm.media,
    dm.situacao
   FROM pessoa a 
   INNER JOIN Matricula m
    ON a.ra = m.ra
   INNER JOIN Disciplina_matricula dm
    ON m.codigo = dm.codigo
   INNER JOIN  Disciplina d
    ON dm.sigla = d.sigla

