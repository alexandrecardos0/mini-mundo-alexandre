USE mini_mundo_alexandre;

-- 1) Listar todos os produtos ativos com preço médio dos SKUs
SELECT
    p.id,
    p.nome,
    p.categoria,
    AVG(s.preco) AS preco_medio
FROM produto p
JOIN SKU s ON s.id_produto = p.id
WHERE p.ativo = 1
GROUP BY p.id, p.nome, p.categoria
ORDER BY p.nome;

-- 2) Listar pedidos com nome do cliente e valor total
SELECT
    p.id           AS pedido_id,
    c.nome         AS cliente,
    l.nome         AS loja,
    p.data,
    p.status,
    p.total
FROM pedido p
JOIN Cliente c ON c.id = p.id_cliente
JOIN Loja l    ON l.id = p.id_loja
ORDER BY p.data DESC;

-- 3) Listar itens de um pedido específico (ex.: pedido 1)
SELECT
    ip.id          AS item_id,
    ip.id_pedido   AS pedido_id,
    s.sku,
    pr.nome        AS produto,
    ip.quantidade,
    ip.preco_unidade,
    ip.total
FROM Item_Pedido ip
JOIN SKU s      ON s.id = ip.id_sku
JOIN produto pr ON pr.id = s.id_produto
WHERE ip.id_pedido = 1
ORDER BY ip.id;

-- 4) Estoque por loja de um SKU específico (ex.: SKU 1)
SELECT
    l.nome      AS loja,
    s.sku,
    e.quantidade
FROM estoque e
JOIN Loja l ON l.id = e.loja_id
JOIN SKU s  ON s.id = e.sku_id
WHERE s.id = 1
ORDER BY l.nome;

-- 5) Pedidos pagos com informações de pagamento
SELECT
    p.id           AS pedido_id,
    c.nome         AS cliente,
    p.total,
    pg.forma_pagamento,
    pg.status      AS status_pagamento,
    pg.valor
FROM pedido p
JOIN Cliente c  ON c.id = p.id_cliente
JOIN Pagamento pg ON pg.id_pedido = p.id
WHERE pg.status = 'CONFIRMADO'
ORDER BY p.data DESC
LIMIT 10;
