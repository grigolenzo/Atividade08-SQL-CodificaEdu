-- =========================================================
-- 05 - Faturamento total agrupado por data
-- =========================================================

SELECT 
    c.data_comanda,
    SUM(i.quantidade * ca.preco_unitario) AS faturamento_total
FROM comanda c
JOIN item_comanda i ON c.cod_comanda = i.cod_comanda
JOIN cardapio ca ON i.cod_cardapio = ca.cod_cardapio
GROUP BY c.data_comanda
ORDER BY c.data_comanda;
