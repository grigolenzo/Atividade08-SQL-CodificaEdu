-- =========================================================
-- 01 - Listagem do cardápio em ordem alfabética
-- =========================================================

SELECT 
    cod_cardapio,
    nome_cafe,
    descricao,
    preco_unitario
FROM cardapio
ORDER BY nome_cafe;
