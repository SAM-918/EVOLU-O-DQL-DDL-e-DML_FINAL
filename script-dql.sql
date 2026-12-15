-- ==============================================================================
-- PROJETO: Sistema de Biblioteca
-- ARQUIVO: script-dql.sql (Data Query Language)
-- OBJETIVO: Investigações de saneamento e relatórios gerenciais.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- INVESTIGAÇÃO PARA SANEAMENTO (UPDATES)
-- ------------------------------------------------------------------------------

-- Investigação 1: Localizar usuário José Silva (id_usuario = 1) para verificar telefone e status ativo.
SELECT id_usuario, nome, telefone, ativo FROM Usuario WHERE nome = 'José Silva';
-- Resultado encontrado: id_usuario=1 | nome='José Silva' | telefone='11-99999-1111' | ativo=NULL

-- Investigação 2: Localizar livros com ano de publicação incorreto na tabela.
SELECT id_livro, titulo, ano_publicacao, isbn FROM Livro WHERE ano_publicacao < 1900;
-- Resultado encontrado: id_livro=1 | titulo='Duna' | ano=1965 | isbn='978-8576573006'

-- Investigação 3: Localizar empréstimos com status 'Ativo' que já passaram do prazo.
SELECT id_emprestimo, id_livro, id_usuario, status FROM Emprestimo WHERE status = 'Ativo' AND data_devolucao_prevista < CURDATE();
-- Resultado encontrado: id_emprestimo=1 | id_livro=1 | id_usuario=1 | status='Ativo'

-- Investigação 4: Localizar multas pendentes que já foram pagas.
SELECT id_multa, valor, status_pagamento FROM Multa WHERE status_pagamento = 'Pendente';
-- Resultado encontrado: id_multa=1 | valor=5.50 | status_pagamento='Pendente'

-- Investigação 5: Localizar funcionários com cargo genérico.
SELECT id_funcionario, nome, cargo FROM Funcionario WHERE cargo = 'Estagiário';
-- Resultado encontrado: id_funcionario=5 | nome='Carlos Eduardo' | cargo='Estagiário'


-- ------------------------------------------------------------------------------
-- INVESTIGAÇÃO PARA EXPURGO (DELETES)
-- ------------------------------------------------------------------------------

-- Investigação 6: Localizar multas zeradas/isentas que são inválidas para o sistema.
SELECT id_multa, id_emprestimo, valor, status_pagamento FROM Multa WHERE valor = 0.00 AND status_pagamento = 'Isento';
-- Resultado encontrado: id_multa=5 | id_emprestimo=5 | valor=0.00 | status_pagamento='Isento'

-- Investigação 7: Localizar empréstimos cancelados ou testes (status 'Devolvido' com observação específica).
SELECT id_emprestimo, status, observacao FROM Emprestimo WHERE id_emprestimo = 5;
-- Resultado encontrado: id_emprestimo=5 | status='Devolvido' | observacao='Sem observações'

-- Investigação 8: Localizar livros sem nenhum empréstimo associado (para deletar).
SELECT L.id_livro, L.titulo FROM Livro L LEFT JOIN Emprestimo E ON L.id_livro = E.id_livro WHERE E.id_emprestimo IS NULL;
-- Resultado encontrado: id_livro=5 | titulo='Use a Cabeça! Java'


-- ------------------------------------------------------------------------------
-- ETAPA 3: RELATÓRIOS GERENCIAIS E ANÁLISE CRUZADA
-- ------------------------------------------------------------------------------

-- 3.1. RELATÓRIO DE CRUZAMENTO COMPLETO (INNER JOIN + ORDER BY)
-- Pergunta de Negócio: Quais são os empréstimos realizados, com detalhes do usuário, livro e funcionário,
-- ordenados do mais recente para o mais antigo?
SELECT 
    U.nome AS Usuario,
    L.titulo AS Livro,
    F.nome AS Funcionario,
    E.data_retirada,
    E.status
FROM Emprestimo E
INNER JOIN Usuario U ON E.id_usuario = U.id_usuario
INNER JOIN Livro L ON E.id_livro = L.id_livro
INNER JOIN Funcionario F ON E.id_funcionario = F.id_funcionario
ORDER BY E.data_retirada DESC, U.nome ASC;

-- Resultado tabular (simulação):
-- | Usuario | Livro | Funcionario | data_retirada | status |
-- |---------|-------|-------------|---------------|--------|
-- | José Silva | Duna | Pedro Santos | 2023-02-12 | Ativo |
-- | Maria Oliveira | Orgulho e Preconceito | Lucas Pereira | 2023-02-13 | Ativo |
-- | Ana Souza | Use a Cabeça! Java | Julia Almeida | 2023-02-14 | Ativo |
-- | Bruno Lima | O Iluminado | Pedro Santos | 2023-02-15 | Ativo |
-- | Carla Dias | Steve Jobs | Lucas Pereira | 2023-02-15 | Devolvido |


-- 3.2. RELATÓRIO DE OCIOSIDADE (LEFT JOIN + WHERE IS NULL)
-- Pergunta de Negócio: Quais livros cadastrados nunca foram emprestados (estão ociosos na prateleira)?
SELECT 
    L.titulo AS Livro,
    C.nome AS Categoria,
    E.nome AS Editora
FROM Livro L
LEFT JOIN Emprestimo Emp ON L.id_livro = Emp.id_livro
LEFT JOIN Categoria C ON L.id_categoria = C.id_categoria
LEFT JOIN Editora E ON L.id_editora = E.id_editora
WHERE Emp.id_emprestimo IS NULL
ORDER BY L.titulo ASC;

-- Resultado tabular (simulação):
-- | Livro | Categoria | Editora |
-- |-------|-----------|---------|
-- | Use a Cabeça! Java | Tecnologia | Alta Books |


-- 3.3. RELATÓRIO DE INDICADORES (INNER JOIN + GROUP BY + AGREGAÇÃO)
-- Pergunta de Negócio: Qual a quantidade de empréstimos e o valor total de multas por usuário?
SELECT 
    U.nome AS Usuario,
    COUNT(E.id_emprestimo) AS Qtd_Emprestimos,
    SUM(M.valor) AS Total_Multas,
    AVG(M.valor) AS Media_Multas
FROM Usuario U
INNER JOIN Emprestimo E ON U.id_usuario = E.id_usuario
LEFT JOIN Multa M ON E.id_emprestimo = M.id_emprestimo
GROUP BY U.id_usuario, U.nome
ORDER BY Total_Multas DESC;

-- Resultado tabular (simulação):
-- | Usuario | Qtd_Emprestimos | Total_Multas | Media_Multas |
-- |---------|------------------|--------------|--------------|
-- | José Silva | 1 | 5.50 | 5.50 |
-- | Maria Oliveira | 1 | 2.00 | 2.00 |
-- | Ana Souza | 1 | 1.50 | 1.50 |
-- | Bruno Lima | 1 | 4.00 | 4.00 |
-- | Carla Dias | 1 | 0.00 | 0.00 |
