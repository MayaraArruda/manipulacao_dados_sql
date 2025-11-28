use restaurante;
select * from produtos;

select nome, categoria from produtos where preco > 30;

select * from clientes;

select nome, telefone, data_nascimento from  clientes where year(data_nascimento) < 1985;

select * from infoprodutos;

select id_produto, ingredientes from infoprodutos where ingredientes like '%carne%';

select nome, categoria from produtos order by categoria, nome;

select nome from produtos order by preco desc limit 5;

select nome from produtos where categoria = 'Prato principal' limit 2 offset 5;

create table backup_pedido as select * from pedidos;

select * from backup_pedido;