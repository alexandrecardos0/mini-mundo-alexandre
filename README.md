Mini Mundo do Alexandre — Experiência Prática em Banco de Dados

Disciplina: Modelagem e Manipulação de Dados
Aluno: Alexandre Augusto Cardoso

Sobre o Projeto

Este repositório contém os scripts SQL desenvolvidos para a Experiência Prática 4 do módulo de Banco de Dados.
O objetivo é demonstrar a aplicação de:

Criação de banco de dados e tabelas (DDL)

Inserção, consulta, atualização e exclusão de dados (DML)

Normalização até a 3FN

Execução e testes em um ambiente real de banco de dados

Boas práticas de versionamento e organização de código

O projeto utiliza o mini-mundo criado nas atividades anteriores, envolvendo:

Clientes

Lojas

Produtos

SKUs

Pedidos

Itens do Pedido

Estoque

Pagamentos

Trocas

Toda a modelagem foi baseada no DER revisado e normalizado.

Estrutura do Repositório
/sql
 ├── 01_schema.sql          → Criação do banco e das tabelas
 ├── 02_inserts.sql         → Comandos INSERT para povoar o banco
 ├── 03_selects.sql         → Consultas SELECT utilizando JOIN, WHERE, ORDER BY, LIMIT
 └── 04_update_delete.sql   → Comandos UPDATE e DELETE com condições

🛠 Ferramentas Utilizadas

MySQL 8
Docker (container mysql-minimundo)
MySQL Workbench


Como executar os scripts

1️⃣ Subir o banco MySQL via Docker
docker run --name mysql-minimundo \
  -e MYSQL_ROOT_PASSWORD=senha123 \
  -p 3308:3306 \
  -d mysql:8

2️⃣ Abrir o MySQL Workbench e conectar:

Host: 127.0.0.1

Porta: 3308

Usuário: root

Senha: senha123

3️⃣ Executar os scripts na ordem:

01_schema.sql → cria o banco e as tabelas

02_inserts.sql → insere dados reais

03_selects.sql → executa consultas

04_update_delete.sql → executa atualizações e exclusões

📄 Consultas Implementadas

O repositório contém pelo menos 5 consultas utilizando:

JOIN

WHERE

ORDER BY

LIMIT

Agregações (ex.: AVG)

Exemplos:

Listar produtos com preço médio por SKU

Listar pedidos com cliente e loja

Listar itens de um pedido

Exibir estoque por loja

Listar pedidos pagos com informações de pagamento

Atualizações e Exclusões

O script final inclui:

3 comandos UPDATE

3 comandos DELETE

Todos com condições seguras e coerentes com o modelo lógico.

Relacionamento com Atividades Anteriores

Este repositório integra:

Mini-mundo da Atividade 1

DER normalizado da Atividade 2 e 3

Implementação SQL da Atividade 4

Assim, demonstra a evolução completa da modelagem → lógica → física → manipulação de dados.

