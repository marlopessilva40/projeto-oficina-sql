use oficina;

-- Quais veículos têm Ordem de Serviço e qual o status de cada uma?

select
    v.placa,
    v.marca,
    v.modelo,
    os.idOS,
    os.statusOs
from veiculo v
inner join OrdemServico os ON v.idVeiculo = os.idVeiculo
order by os.idOs;

-- Qual o nome de cada cliente e quais veículos pertencem a ele?
select
	c.nome as cliente,
    c.tipoCliente,
    v.placa,
    v.modelo,
    v.ano
from cliente as c
inner join veiculo as v  on c.idcliente = v.idcliente
order by c.nome;


-- Quantas Ordens de Serviço cada mecânico assumiu?
desc ordemservico;
desc mecanico;

select 
	m.nome as Mecânico,
    m.especialidade,
    count(idos) as totalOs
from mecanico m
inner join ordemServico as os on m.idmecanico = os.idmecanicoResponsavel
group by m.idmecanico, m.nome, m.especialidade
order by totalOs desc;

show tables;
-- Quais peças saíram em mais de 1 unidade somando todas as OS?
select * from ordemServico;
select * from peca;
select * from os_peca;
select 
	p.codigo, p.descricao,
    sum(osp.quantidade) as totalQuantidadeUsadas
from peca p
inner join os_Peca as osp on p.idPeca = osp.idPeca
group by p.idPeca, p.codigo, p. descricao
having sum(osp.quantidade)>1
order by totalQuantidadeUsadas desc;

-- Qais Ordens de Serviço têm valor total em peças maior que R$ 200,00?
show tables;
select * from ordemservico;
select * from os_Peca;
select * from peca;

;
select
	os.idOs,
    os.statusOs,
    sum(osp.quantidade  * osp.precoUnitarioCobrado) as totalPecas
from ordemServico as os	
inner join os_Peca as  osp on os.idOs = osp.idOs
group by os.idOs,os.statusOs
having sum(osp.quantidade * osp.precoUnitarioCobrado) > 200.00
order by totalPecas desc;

-- Quais clientes possuem 2 ou mais veículos cadastrados
select * from veiculo;
select 
	c.nome as cliente,
    c.tipoCliente,
	count(v.idveiculo) as qtdVeiculos,
    group_concat(concat(v.modelo, '(',v.placa, ')') separator',') as veiculos
from cliente as c
inner join veiculo as v on c.idCliente = v.idCliente
group by c.idCliente, c.nome, c.tipoCliente
having count(v.idveiculo) >= 1;