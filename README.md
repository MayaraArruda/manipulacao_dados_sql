# manipulacao_dados_sql
Projeto completo de SQL — modelagem, manipulação e consultas

Este projeto faz parte do módulo de SQL do curso da EBAC e tem como objetivo praticar:
- criação de um banco de dados relacional
- modelagem de tabelas
- inserção e atualização de dados
- consultas SQL com joins e agregações
- tratamento de dados fictícios
- análise básica a partir das consultas

O contexto do projeto é a operação de um restaurante, incluindo pedidos, clientes, produtos, pagamentos e garçons.

Objetivos do Projeto:
- Criar a estrutura completa do banco utilizando DDL
- Popular as tabelas com dados realistas usando DML
- Realizar consultas que respondem perguntas sobre o funcionamento do restaurante
- Aplicar boas práticas de modelagem e normalização

Modelagem do Banco de Dados - o banco contém tabelas que simulam a operação do restaurante.

Tabelas criadas
- clientes
- garcons
- produtos
- pedidos
- itens_pedido
- pagamentos

Relacionamentos principais:
- 1 cliente → muitos pedidos
- 1 garçom → muitos pedidos
- 1 pedido → muitos itens
- 1 produto → muitos itens de pedido
- 1 pedido → 1 pagamento

Tecnologias Utilizadas:
- MySQL / MySQL Workbench
- SQL (DDL, DML, DQL)
- Conceitos de chave primária e estrangeira
- Modelagem relacional

O que o Script Inclui
1. Estruturação do Banco (DDL)
- Criação de tabelas
- Definição de chaves
- Relacionamentos entre entidades
- Tipos de dados adequados

2. Inserção de Dados (DML)
- Cadastro de clientes
- Cadastro de produtos
- Pedidos fictícios
- Itens pedidos com quantidades
- Pagamentos realizados

3. Consultas (DQL)
- O projeto inclui consultas como:
- Listar todos os pedidos com nome do cliente e do garçom
- Calcular valor total de cada pedido
- Selecionar produtos mais vendidos
- Identificar clientes que mais pediram
- Consultar total de vendas por período
- Total de vendas por garçom
- Média de valor dos pedidos

Essas consultas atendem ao objetivo do módulo e demonstram domínio dos comandos SQL essenciais.

Exemplos de Perguntas Respondidas
- Quanto o restaurante faturou em determinado período?
- Quais são os produtos mais vendidos?
- Quais garçons tiveram maior volume de vendas?
- Quais clientes são mais frequentes?
- Qual o ticket médio do restaurante?

Aprendizados-chave
- Criação de modelo relacional completo
- Tradução de regras de negócio para estrutura de dados
- Escrita de consultas com joins, agrupamentos e filtros
- Compreensão da relação entre tabelas e operações do restaurante
- Preparação para análises futuras em Power BI e Python

Mayara Arruda
LinkedIn: linkedin.com/in/mayara-arruda1/
