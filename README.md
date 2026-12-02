# Banco de Dados Escolar – Modelagem e Consultas SQL

![SQL](https://img.shields.io/badge/SQL-modelagem%20relacional-4479A1)
![Status](https://img.shields.io/badge/status-concluído-brightgreen)

Modelagem de um banco de dados escolar: criação das tabelas com chaves primárias e estrangeiras, inserção de dados fictícios e consultas.

## Modelo

| Tabela | Conteúdo | Relacionamentos |
|---|---|---|
| `Alunos` | Dados cadastrais dos alunos | — |
| `Professores` | Dados cadastrais dos professores | — |
| `Disciplinas` | Nome, descrição e carga horária | professor responsável |
| `Turmas` | Nome e ano letivo | professor orientador |
| `Turma_Disciplinas` | Disciplinas de cada turma | turma × disciplina (N:N) |
| `Turma_Alunos` | Alunos de cada turma | turma × aluno (N:N) |
| `Notas` | Notas e datas de avaliação | aluno × disciplina |

## Estrutura

```
sql-banco-escolar/
├── sql/
│   ├── 01_criacao_tabelas.sql
│   ├── 02_insercao_dados.sql
│   └── 03_consultas.sql
└── README.md
```

## Como executar

Execute os scripts da pasta `sql/` em ordem em um banco relacional (por exemplo, SQLite ou MySQL).

## Próximos passos

- Consultas com `JOIN` entre turmas, alunos e notas (ex.: média por disciplina)
- Funções de janela para ranking de alunos por turma

## Dados

Todos os nomes, endereços e contatos são **fictícios**.

## Autor

João Victor Carvalho de Souza · [Currículo online](https://joaovictocarvallho.github.io) · [LinkedIn](https://www.linkedin.com/in/jo%C3%A3o-victor-carvalho-de-souza-750ab81b8)
