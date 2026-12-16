# Implementa-o-SQL-DDL-e-DML-com-Narrativa-de-Dados-
Este repositório contém a implementação de um banco de dados para uma BIBLIOTECA.

1 - script-ddl.sql: Estrutura das tabelas (DDL).

2 - script-dml.sql: Inserções, atualizações e exclusões.

3 - script-dql.sql: Investigações e relatórios.

## Execução no MySQL 8.0

Selecione um banco de testes vazio no MySQL Workbench. Execute os blocos na ordem abaixo.

1. DDL até o último CREATE TABLE.
2. DML até o fim do cenário 4 para inserir os dados originais.
3. DDL etapa 1 para alterar as tabelas já preenchidas.
4. DQL de saneamento para identificar os oito registros.
5. DML cenário 5 para executar os oito UPDATEs e inserir as três cópias de demonstração.
6. DQL de expurgo para comparar as multas e verificar dependências.
7. DML cenário 6 somente após confirmar os pares 1/6, 2/7 e 3/8 e a ausência de dependências.
8. DQL etapa 3 para consultar os relatórios.
