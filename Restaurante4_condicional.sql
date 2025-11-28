use restaurante;

select * from pedidos where id_funcionario = 4 and status = 'Pendente';

select * from pedidos where not status = 'Concluido';

select id_pedido from pedidos where id_produto in (1, 3, 5, 7, 8);

select * from clientes;

select nome from clientes where nome like 'C%';

select * from infoprodutos;

select * from infoprodutos where ingredientes like '%carne%' or '%frango%';

select * from produtos;

select nome, preco from produtos where preco between 20 and 30;

select * from pedidos where id_pedido = 6;

update pedidos set status = null where id_pedido = 6;

select id_pedido, status from pedidos where status is null;

select id_pedido, ifnull(status,'Cancelado')
as status_tratado from pedidos;

select * from funcionarios;

select nome, cargo, salario, if(salario > 3000, 'Acima da média', 'Abaixo da média') 
as media_salario from funcionarios;