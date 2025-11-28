use restaurante;

select * from produtos;
select * from infoprodutos;
select * from pedidos;
select * from clientes;
select * from funcionarios;

create view resumo_pedido as 
select pe.id_pedido, pe.quantidade, pe.data_pedido, c.nome as nome_cliente, c.email, f.nome as nome_funcionario, pr.nome as nome_produto, pr.preco
from pedidos pe
join clientes c on pe.id_cliente = c.id_cliente
join funcionarios f on pe.id_funcionario = f.id_funcionario
join produtos pr on pe.id_produto = pr.id_produto;

select id_pedido, nome_cliente, sum(quantidade * preco) as total_pedido from resumo_pedido group by id_pedido, nome_cliente;

create or replace view resumo_pedido as 
select pe.id_pedido, pe.quantidade, pe.data_pedido, c.nome as nome_cliente, c.email, f.nome as nome_funcionario, pr.nome as nome_produto, pr.preco, sum(pe.quantidade * pr.preco) as total_pedido
from pedidos pe
join clientes c on pe.id_cliente = c.id_cliente
join funcionarios f on pe.id_funcionario = f.id_funcionario
join produtos pr on pe.id_produto = pr.id_produto
group by id_pedido, nome_cliente;

select id_pedido, nome_cliente, total_pedido from resumo_pedido;

explain
select id_pedido, nome_cliente, total_pedido from resumo_pedido;


delimiter //
create function BuscaIngredientesProduto (idProduto int)
returns varchar (500)
reads sql data
begin
	declare ingProdutos varchar (500);
    select ingredientes into ingProdutos from infoprodutos where id_produto = idProduto;
    return ingProdutos;
end //
delimiter ;

select BuscaIngredientesProduto(10);

delimiter //
create function mediaPedido (idPedido int)
returns varchar (100)
reads sql data
begin
    DECLARE totalDoPedido DECIMAL(10,2);
    DECLARE mediaGeral DECIMAL(10,2);
    DECLARE mensagem VARCHAR(100);
    
    -- Calcular o total do pedido recebido como argumento
    SELECT SUM(p.quantidade * pr.preco)
    INTO totalDoPedido
    FROM pedidos p
    JOIN produtos pr ON p.id_produto = pr.id_produto
    WHERE p.id_pedido = idPedido;
    
    -- Calcular a média de todos os pedidos
    SELECT AVG(sub.total_pedido)
    INTO mediaGeral
    FROM (
        SELECT p.id_pedido, SUM(p.quantidade * pr.preco) AS total_pedido
        FROM pedidos p
        JOIN produtos pr ON p.id_produto = pr.id_produto
        GROUP BY p.id_pedido
    ) AS sub;
    
    -- Comparar o total do pedido com a média geral
    IF totalDoPedido > mediaGeral THEN
        SET mensagem = 'O total do pedido está acima da média.';
    ELSEIF totalDoPedido < mediaGeral THEN
        SET mensagem = 'O total do pedido está abaixo da média.';
    ELSE
        SET mensagem = 'O total do pedido é igual à média.';
    END IF;

    RETURN mensagem;
END //

DELIMITER ;


drop function mediaPedido;

select mediaPedido(5);
select mediaPedido(6);
    




