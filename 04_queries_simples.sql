use oficina;

SELECT * FROM Cliente;
SELECT * FROM Veiculo;
SELECT * FROM Mecanico;
SELECT * FROM Servico;

-- --------------------------------------------------------------
SELECT nome, telefone, tipoCliente
FROM Cliente;

SELECT codigo, descricao, precoUnitario, estoqueAtual
FROM Peca;

-- Apenas clientes pessoa Juridica
select nome, telefone, email
from cliente
where tipoCliente = "PJ";


-- Ordem de Serviço concluidas
Select * from OrdemServico;
Select idOs, idVeiculo, dataAbertura,dataConclusao, statusOs
from ordemServico
where statusOs = "Concluida";

-- Peças com preço acima de 100,00
select * from peca;
select idPeca as Peça, descricao, precoUnitario
from Peca
where precoUnitario >= 100.00;

-- Serviço do mais caro para  o mais barato
select * from servico;

select idServico,descricao, precoBase
from servico
order by precoBase Desc;

-- veiculos ordenados por ano 
select * from veiculo;

select idveiculo, modelo, placa , ano
from veiculo
order by ano desc;

-- contar o total de ordemServico
select * from  ordemServico;

select count(*) as totalOs
from OrdemServico;

Select statusOs, count(*) as quantidades
from OrdemServico
group by statusos;














