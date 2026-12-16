-- INVESTIGAÇÃO PARA SANEAMENTO (UPDATES)
SELECT id_usuario, nome, telefone
FROM Usuario
WHERE nome IN ('José Silva', 'Maria Oliveira')
ORDER BY id_usuario;
-- Resultado encontrado: 1 | José Silva | 11-99999-1111
-- 2 | Maria Oliveira | 11-99999-2222

SELECT id_editora, nome, telefone_contato
FROM Editora
WHERE nome IN ('Aleph', 'Martin Claret')
ORDER BY id_editora;
-- Resultado encontrado: 1 | Aleph | 11-5555-1000
-- 2 | Martin Claret | 11-5555-2000

SELECT id_emprestimo, data_devolucao_prevista, data_devolucao_real, status
FROM Emprestimo
WHERE status = 'Ativo' AND data_devolucao_real IS NULL
    AND data_devolucao_prevista < CURDATE()
ORDER BY id_emprestimo;
-- Resultado encontrado: 1 | 2023-02-27 | NULL | Ativo
-- 2 | 2023-02-28 | NULL | Ativo
-- 3 | 2023-03-01 | NULL | Ativo
-- 4 | 2023-03-02 | NULL | Ativo

-- INVESTIGAÇÃO PARA EXPURGO (DELETES)

-- Quais multas repetem todos os dados de uma cobrança anterior?
SELECT original.id_multa AS original, copia.id_multa AS duplicada,
       copia.id_emprestimo, copia.valor, copia.data_geracao, copia.status_pagamento
FROM Multa original
INNER JOIN Multa copia ON copia.id_emprestimo = original.id_emprestimo
    AND copia.valor = original.valor
    AND copia.data_geracao = original.data_geracao
    AND copia.status_pagamento = original.status_pagamento
WHERE copia.id_multa > original.id_multa
ORDER BY copia.id_multa;
-- Resultado encontrado: 1 | 6 | 1 | 5.50 | 2023-02-28 | Pendente
-- 2 | 7 | 2 | 2.00 | 2023-03-01 | Pago
-- 3 | 8 | 3 | 1.50 | 2023-03-02 | Pendente

-- Quais tabelas dependem de Multa?
SELECT TABLE_NAME, COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE REFERENCED_TABLE_SCHEMA = DATABASE()
    AND LOWER(REFERENCED_TABLE_NAME) = 'multa';
-- Resultado encontrado: nenhuma chave estrangeira aponta para Multa.

-- ETAPA 3 — Relatórios gerenciais

-- Quem retirou cada livro, quando e em qual situação está o empréstimo?
SELECT Usuario.nome, Livro.titulo, Emprestimo.data_retirada, Emprestimo.status
FROM Emprestimo
INNER JOIN Usuario ON Usuario.id_usuario = Emprestimo.id_usuario
INNER JOIN Livro ON Livro.id_livro = Emprestimo.id_livro
ORDER BY Emprestimo.data_retirada DESC, Usuario.nome;
-- Resultado encontrado: nome | titulo | data_retirada | status
-- Bruno Lima | O Iluminado | 2023-02-15 | Atrasado
-- Carla Dias | Steve Jobs | 2023-02-15 | Devolvido
-- Ana Souza | Use a Cabeça! Java | 2023-02-14 | Atrasado
-- Maria Oliveira | Orgulho e Preconceito | 2023-02-13 | Atrasado
-- José Silva | Duna | 2023-02-12 | Atrasado

-- Quais livros nunca foram emprestados e de quais categorias são?
SELECT Livro.titulo, Categoria.nome AS categoria
FROM Livro
LEFT JOIN Categoria ON Categoria.id_categoria = Livro.id_categoria
LEFT JOIN Emprestimo ON Emprestimo.id_livro = Livro.id_livro
WHERE Emprestimo.id_emprestimo IS NULL
ORDER BY Livro.titulo;
-- Resultado encontrado: titulo | categoria
-- (0 linhas)

-- Quantas multas foram lançadas por usuário e qual foi o valor total?
SELECT Usuario.nome, COUNT(Multa.id_multa) AS quantidade, SUM(Multa.valor) AS total
FROM Usuario
INNER JOIN Emprestimo ON Emprestimo.id_usuario = Usuario.id_usuario
INNER JOIN Multa ON Multa.id_emprestimo = Emprestimo.id_emprestimo
GROUP BY Usuario.id_usuario, Usuario.nome
ORDER BY total DESC;
-- Resultado encontrado: nome | quantidade | total
-- José Silva | 1 | 5.50
-- Bruno Lima | 1 | 4.00
-- Maria Oliveira | 1 | 2.00
-- Ana Souza | 1 | 1.50
-- Carla Dias | 1 | 0.00
