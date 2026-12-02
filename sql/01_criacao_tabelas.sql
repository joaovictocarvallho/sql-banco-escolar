-- Criação das tabelas
-- Projeto: Banco de Dados Escolar (dados fictícios)

CREATE TABLE Alunos (
  ID_aluno int primary key,
  nome_aluno varchar (100),
  data_nascimento date ,
  genero varchar (20),
  endereco varchar (100),
  telefone_contato varchar (20),
  email varchar (100)) ;
  
  
  create TABLE Professores(
    ID_Professor int PRIMARY KEY,
    Nome_Professor varchar (100),
    Data_Nascimento date ,
    Genero varchar (20),
    Telefone_Contato varchar (20),
    Email varchar (100)) ;
    
    create table Disciplinas(
      ID_Disciplina int PRIMARY key,
      Nome_Disciplina varchar (100),
      Descricao text,
      Carga_Horaria int ,
      ID_Professor int,
      FOREIGN key(id_professor) REFERENCES Professores(id_professor));
      
      create TABLE Turmas (
      ID_Turma int PRIMARY KEY,
      Nome_Turma varchar (100),
      Ano_Letivo INT,
      ID_Professor_Orientador INT,
       FOREIGN key (id_professor_orientador) REFERENCES Professores(id_professor));  
        
      create table Turma_Disciplinas (
      ID_Turma int ,
      ID_Disciplina int,
       FOREIGN key (id_disciplina) REFERENCES Disciplinas(id_disciplina),
      PRIMARY KEY (id_turma, id_disciplina),
      FOREIGN KEY (id_turma) REFERENCES Turmas(id_turma),
        FOREIGN KEY (id_disciplina) references Disciplinas(id_disciplina)) ;
       
       create table Turma_Alunos(
       ID_Turma int,
       ID_Aluno int,
       PRIMARY key (id_turma, id_aluno),
       FOREIGN key (id_turma) REFERENCES Turmas(id_turma),
       FOREIGN key (id_aluno) REFERENCES Alunos(id_aluno));
       
       create table Notas (
         id_nota int PRIMARY key ,
         id_aluno int,
       id_disciplina int,
         valor_nota float ,
         data_avaliacao date,
         FOREIGN key (id_aluno) REFERENCES Alunos (id_aluno),
         FOREIGN key (id_disciplina) REFERENCES Disciplinas(id_disciplina));
