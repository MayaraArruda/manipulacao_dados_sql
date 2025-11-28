use restaurante;

select * from pedidos;

select count(id_pedido) as total_pedidos from pedidos;

select count(distinct (id_cliente)) as qtt_clientes from pedidos;

select * from produtos;

select min(preco) from produtos;
select max(preco) from produtos;

select distinct nome, preco, 
dense_rank() over (order by preco desc) as ranking_preco 
from produtos limit 5;

select categoria, round(avg(preco), 2) as media_preco from produtos group by categoria;

select * from infoprodutos;

select fornecedor, count(id_produto) as qtt_produtos from infoprodutos group by fornecedor;

select fornecedor, count(id_produto) as qtt_produtos from infoprodutos group by fornecedor having count(id_produto) > 1;

select id_cliente, count(id_pedido) as qtt_pedidos from pedidos group by id_cliente having count(id_pedido) = 1;
