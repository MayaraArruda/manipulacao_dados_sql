use restaurante;

select * from produtos;
select * from infoprodutos;
select * from pedidos;
select * from clientes;
select * from funcionarios;

select produtos.id_produto, produtos.nome, produtos.descricao, infoprodutos.ingredientes
from produtos
join infoprodutos
on produtos.id_produto = infoprodutos.id_produto;

select pedidos.id_pedido, pedidos.quantidade, pedidos.data_pedido, clientes.nome, clientes.email
from pedidos
join clientes
on pedidos.id_cliente = clientes.id_cliente;

select clientes.nome, clientes.email, pedidos.id_pedido, pedidos.quantidade, pedidos.data_pedido, funcionarios.nome
from clientes 
join pedidos on clientes.id_cliente = pedidos.id_cliente
join funcionarios on pedidos.id_funcionario = funcionarios.id_funcionario;

select clientes.nome, clientes.email, pedidos.id_pedido, pedidos.quantidade, pedidos.data_pedido, funcionarios.nome
from pedidos 
join clientes on clientes.id_cliente = pedidos.id_cliente
join funcionarios on pedidos.id_funcionario = funcionarios.id_funcionario
join produtos on pedidos.id_produto = produtos.id_produto;

select clientes.nome, pedidos.id_pedido, pedidos.status
from clientes
join pedidos on clientes.id_cliente = pedidos.id_cliente
where status = 'pendente'
order by id_pedido desc;

select clientes.nome, pedidos.id_pedido
from clientes
left join pedidos on clientes.id_cliente = pedidos.id_cliente
where id_pedido is null;

select clientes.nome, count(id_pedido) as total_pedidos
from clientes
left join pedidos on clientes.id_cliente = pedidos.id_cliente
group by clientes.nome;

select pe.id_pedido, sum(pr.preco * pe.quantidade) as total_gasto
from pedidos pe
join produtos pr on pe.id_produto = pr.id_produto
group by pe.id_pedido;
