-- =========================================================
-- 02 - Listagem das comandas com seus itens detalhados
-- =========================================================

SELECT 
    c.cod_comanda,
    c.data_comanda,
    c.mesa,
    c.nome_cliente,
    ca.nome_cafe,
    ca.descricao,
    i.quantidade,
    ca.preco_unitario,
    (i.quantidade * ca.preco_unitario) AS valor_total_item
FROM comanda c
JOIN item_comanda i ON c.cod_comanda = i.cod_comanda
JOIN cardapio ca ON i.cod_cardapio = ca.cod_cardapio
ORDER BY c.data_comanda, c.cod_comanda, ca.nome_cafe;
