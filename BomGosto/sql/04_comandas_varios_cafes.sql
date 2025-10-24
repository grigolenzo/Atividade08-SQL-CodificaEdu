-- =========================================================
-- 04 - Comandas que possuem mais de um tipo de café
-- =========================================================

SELECT 
    c.cod_comanda,
    c.data_comanda,
    c.mesa,
    c.nome_cliente,
    SUM(i.quantidade * ca.preco_unitario) AS valor_total
FROM comanda c
JOIN item_comanda i ON c.cod_comanda = i.cod_comanda
JOIN cardapio ca ON i.cod_cardapio = ca.cod_cardapio
GROUP BY c.cod_comanda, c.data_comanda, c.mesa, c.nome_cliente
HAVING COUNT(i.cod_cardapio) > 1
ORDER BY c.data_comanda;
