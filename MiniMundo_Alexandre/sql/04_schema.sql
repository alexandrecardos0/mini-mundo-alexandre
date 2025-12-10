USE mini_mundo_alexandre;

-- UPDATES

-- 1) Atualizar status de um pedido para PAGO
UPDATE pedido
SET status = 'PAGO'
WHERE id = 2;

-- 2) Aplicar desconto em pedidos com total maior que 100 e sem cupom
UPDATE pedido
SET desconto = 20.00,
    cupom = 'PROMO20'
WHERE total > 100
  AND cupom IS NULL;

-- 3) Atualizar quantidade de estoque após uma venda (ex.: SKU 1 na Loja 1)
UPDATE estoque
SET quantidade = quantidade - 1
WHERE sku_id = 1
  AND loja_id = 1;


-- DELETES

-- 1) Deletar trocas com valor_gerado igual a 0 (registros inválidos)
DELETE FROM troca
WHERE valor_gerado = 0;

-- 2) Deletar pagamentos com status CANCELADO
DELETE FROM Pagamento
WHERE status = 'CANCELADO';

-- 3) Deletar pedidos em status ABERTO sem pagamento associado
DELETE FROM pedido
WHERE status = 'ABERTO'
  AND id NOT IN (SELECT id_pedido FROM Pagamento);
