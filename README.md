# Sistema de Biblioteca — Evolução e Manutenção de Banco de Dados

## Sobre o projeto

Este projeto acadêmico apresenta a criação e a evolução de um banco de dados relacional para uma biblioteca de bairro. A proposta simula situações do cotidiano da biblioteca, desde a organização do acervo e o cadastro de usuários até o controle de empréstimos, devoluções e multas.

Além da implementação inicial, o projeto aborda a manutenção de um banco de dados em funcionamento, realizando alterações na estrutura, correções de registros, remoção de duplicidades e elaboração de relatórios.

## Funcionalidades

- Cadastro de livros, autores, editoras e categorias.
- Cadastro de usuários e funcionários.
- Registro e acompanhamento de empréstimos e devoluções.
- Identificação de empréstimos atrasados.
- Registro e controle de multas.
- Atualização e correção de informações cadastradas.
- Identificação e remoção de cobranças duplicadas.
- Consultas e relatórios para auxiliar na gestão da biblioteca.

## Tecnologias utilizadas

- MySQL 8.0
- MySQL Workbench
- SQL (DDL, DML e DQL)
- Draw.io

## Desenvolvimento do projeto

Inicialmente, foram criadas oito tabelas relacionadas entre si e inseridos 40 registros de demonstração para simular o funcionamento da biblioteca.

### Etapa 1 — Evolução da estrutura (DDL)

Foram realizadas alterações nas tabelas existentes, sem a necessidade de recriar o banco de dados:

- Adição do campo `ativo` para identificar a situação cadastral dos usuários.
- Ampliação do campo `telefone` para comportar números maiores.
- Adição do campo `observacao` para registrar informações sobre os empréstimos.

### Etapa 2 — Saneamento e expurgo de dados (DML e DQL)

Foram realizadas consultas para identificar informações que precisavam ser corrigidas ou removidas:

- Padronização dos telefones de usuários e editoras.
- Atualização da situação dos empréstimos vencidos.
- Identificação e exclusão de multas duplicadas após a verificação de dependências.
- Preservação dos registros originais.

### Etapa 3 — Relatórios gerenciais (DQL)

Foram desenvolvidas três consultas para auxiliar na gestão da biblioteca:

- Histórico de empréstimos dos usuários.
- Identificação de livros que nunca foram emprestados.
- Quantidade e valor total das multas por usuário.

## Modelagem do banco de dados

### Modelo Entidade-Relacionamento (MER)

Desenvolvido no Draw.io, o modelo apresenta as entidades, seus atributos, relacionamentos e cardinalidades, representando a estrutura conceitual do banco de dados.

<img width="1082" height="732" alt="Modelo Entidade-Relacionamento" src="https://github.com/user-attachments/assets/3de0928a-cccb-425e-9892-95bf0e3d139d" />

### Modelo Relacional

Gerado no MySQL Workbench, o modelo apresenta a estrutura final das tabelas, os tipos de dados, as chaves primárias e estrangeiras e seus relacionamentos.

<img width="770" height="1104" alt="Modelo Relacional" src="https://github.com/user-attachments/assets/f21a7053-9a41-453c-8fae-1569174faf18" />

## Organização do repositório

- `README.md` — Documentação do projeto.
- `script-ddl.sql` — Criação e alteração das tabelas.
- `script-dml.sql` — Inserção, atualização e exclusão de registros.
- `script-dql.sql` — Consultas, investigações e relatórios.

## Como executar

Utilize o MySQL Workbench com o MySQL 8.0.16 ou superior.

Crie e selecione um banco de dados vazio:

```sql
CREATE DATABASE biblioteca;
USE biblioteca;
```

Execute os scripts por etapas, seguindo a ordem abaixo:

1. DDL — Criação das tabelas.
2. DML — Inserção dos dados iniciais até o cenário 4.
3. DDL — Alteração da estrutura das tabelas.
4. DQL — Investigação dos registros que precisam de correção.
5. DML — Atualização dos registros e simulação de duplicidades (cenário 5).
6. DQL — Identificação das duplicidades e verificação de dependências.
7. DML — Exclusão dos registros duplicados após a conferência (cenário 6).
8. DQL — Execução dos relatórios gerenciais.

> Utilize um banco de dados de testes vazio e respeite a ordem de execução dos comandos. A consulta de empréstimos vencidos considera a data de execução.

## Conclusão

O projeto permitiu aplicar os conhecimentos de SQL na criação, evolução e manutenção de um banco de dados relacional, demonstrando a importância da integridade dos dados, da correção de inconsistências e da utilização de consultas para auxiliar na gestão de uma biblioteca.
