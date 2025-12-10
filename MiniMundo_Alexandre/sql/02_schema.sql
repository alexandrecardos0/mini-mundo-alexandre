USE mini_mundo_alexandre;

--  LOJA
INSERT INTO Loja (id, nome, cnpj, endereco) VALUES
  (1, 'Loja Centro', '11.111.111/0001-11', 'Rua Central, 100'),
  (2, 'Loja Shopping', '22.222.222/0001-22', 'Av. Shopping, 200');

--  CLIENTE
INSERT INTO Cliente (id, nome, cpf, email, telefone) VALUES
  (1, 'Maria Silva', '111.111.111-11', 'maria@example.com', '(47) 99999-1111'),
  (2, 'João Souza', '222.222.222-22', 'joao@example.com', '(47) 98888-2222');

--  PRODUTO
INSERT INTO produto (id, nome, categoria, descricao, ativo) VALUES
  (1, 'Camiseta Básica', 'Vestuário', 'Camiseta 100% algodão', 1),
  (2, 'Calça Jeans', 'Vestuário', 'Calça jeans azul', 1);

--  SKU (variações dos produtos)
INSERT INTO SKU (id, id_produto, sku, cor, tamanho, preco) VALUES
  (1, 1, 'CAMBAS-P-BR', 'Branca', 'P', 49.90),
  (2, 1, 'CAMBAS-M-PR', 'Preta', 'M', 49.90),
  (3, 2, 'CALJEANS-40-AZ', 'Azul', '40', 129.90);

--  ESTOQUE (por loja e SKU)
INSERT INTO estoque (sku_id, loja_id, quantidade) VALUES
  (1, 1, 50),
  (2, 1, 30),
  (3, 2, 20);

--  PEDIDO
INSERT INTO pedido (id, id_cliente, id_loja, data, canal, status, total, desconto, cupom) VALUES
  (1, 1, 1, '2025-11-01 10:30:00', 'ONLINE', 'PAGO', 149.80, 0.00, NULL),
  (2, 2, 2, '2025-11-02 15:00:00', 'LOJA_FISICA', 'ABERTO', 129.90, 10.00, 'DESCONTO10');

--  ITENS DO PEDIDO
INSERT INTO Item_Pedido (id, id_pedido, id_sku, quantidade, preco_unidade, total) VALUES
  (1, 1, 1, 2, 49.90, 99.80),
  (2, 1, 2, 1, 49.90, 49.90),
  (3, 2, 3, 1, 129.90, 129.90);

--  PAGAMENTO
INSERT INTO Pagamento (
    id, id_pedido, forma_pagamento, gateway, transaction_id,
    autorizado_em, capturado_em, valor, status, payload_json,
    created_at, updated_at
) VALUES
  (1, 1, 'CARTAO', 'Stripe', 'TX123',
   '2025-11-01 10:31:00', '2025-11-01 10:32:00', 149.80, 'CONFIRMADO',
   NULL, '2025-11-01 10:32:00', '2025-11-01 10:32:00');

--  TROCA (exemplo)
INSERT INTO troca (id, id_Item_pedido, data, motivo, itens_json, valor_gerado, forma) VALUES
  (1, 1, '2025-11-05', 'Tamanho não serviu', NULL, 49.90, 'VALE_COMPRA');
