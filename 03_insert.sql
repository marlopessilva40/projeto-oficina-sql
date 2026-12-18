USE oficina;

-- 1. Cliente (10 registos: 1..6 PF, 7..10 PJ)
INSERT INTO Cliente (nome, telefone, email, tipoCliente) VALUES
('Lucas Almeida', '11981112233', 'lucas.almeida@email.com', 'PF'),
('Mariana Souza', '11982223344', 'mariana.souza@email.com', 'PF'),
('Rafael Costa', '11983334455', 'rafael.costa@email.com', 'PF'),
('Fernanda Lima', '11984445566', 'fernanda.lima@email.com', 'PF'),
('Bruno Rocha', '11985556677', 'bruno.rocha@email.com', 'PF'),
('Camila Mendes', '11986667788', 'camila.mendes@email.com', 'PF'),
('Transportadora Paulista Ltda', '1132114455', 'contato@transpaulista.com.br', 'PJ'),
('Padaria Central Itu ME', '1140223344', 'adm@padariacentralitu.com.br', 'PJ'),
('Construtora Horizonte SA', '1135667788', 'frota@construtorahorizonte.com.br', 'PJ'),
('Distribuidora Vale Express Ltda', '1140119988', 'manutencao@valeexpress.com.br', 'PJ');

-- 2. ClientePF (6 registos correspondentes aos clientes PF 1..6)
INSERT INTO ClientePF (idCliente, cpf, dataNascimento) VALUES
(1, '12345678901', '1988-04-12'),
(2, '23456789012', '1992-09-23'),
(3, '34567890123', '1985-01-30'),
(4, '45678901234', '1995-07-18'),
(5, '56789012345', '1980-11-05'),
(6, '67890123456', '1990-03-14');

-- 3. ClientePJ (4 registos correspondentes aos clientes PJ 7..10)
INSERT INTO ClientePJ (idCliente, cnpj, razaoSocial, nomeFantasia) VALUES
(7, '11222333000181', 'Transportadora Paulista Ltda', 'TransPaulista'),
(8, '22333444000192', 'Padaria Central de Itu Ltda ME', 'Padaria Central'),
(9, '33444555000103', 'Construtora Horizonte S.A.', 'Horizonte Engenharia'),
(10, '44555666000114', 'Distribuidora Vale Express Ltda', 'Vale Express');

-- 4. Veiculo (10 registos)
show columns from veiculo;

alter table veiculo
	add column marca varchar(45) not null after placa;

INSERT INTO Veiculo (idCliente, placa, marca, modelo, ano, cor) VALUES
(1, 'ABC1D23', 'Volkswagen', 'Gol 1.6', 2019, 'Prata'),
(2, 'EFG4H56', 'Hyundai', 'HB20 1.0', 2021, 'Branco'),
(3, 'IJK7L89', 'Toyota', 'Corolla XEi', 2020, 'Preto'),
(4, 'MNO2P34', 'Fiat', 'Argo Drive', 2022, 'Cinza'),
(5, 'QRS5T67', 'Chevrolet', 'Onix Plus', 2021, 'Vermelho'),
(6, 'UVW8X90', 'Honda', 'Fit EX', 2018, 'Azul'),
(7, 'YZA1B23', 'Mercedes-Benz', 'Accelo 1016', 2020, 'Branco'),
(8, 'BCD4E56', 'Fiat', 'Fiorino Furgao', 2019, 'Branco'),
(9, 'FGH7I89', 'Volkswagen', 'Saveiro Robust', 2022, 'Prata'),
(10, 'JKL0M12', 'Renault', 'Master Furgão', 2021, 'Branco');

-- 5. Mecanico (10 registos)
INSERT INTO Mecanico (nome, especialidade, valorHora, ativo) VALUES
('Carlos Eduardo', 'Motor e Injeção', 110.00, 1),
('Paulo Henrique', 'Suspensão e Freios', 95.00, 1),
('Anderson Silva', 'Transmissão e Embreagem', 115.00, 1),
('Diego Martins', 'Elétrica e Diagnóstico', 105.00, 1),
('Rodrigo Oliveira', 'Ar-Condicionado', 90.00, 1),
('Marcos Vinicius', 'Revisão Preventiva', 85.00, 1),
('Tiago Santos', 'Diesel e Linha Pesada', 130.00, 1),
('Fábio Pereira', 'Direção e Alinhamento', 95.00, 1),
('Renato Gomes', 'Arrefecimento', 90.00, 1),
('Eduardo Rocha', 'Mecânica Geral', 88.00, 0);

-- 6. Servico (10 registos)
INSERT INTO Servico (descricao, precoBase) VALUES
('Troca de óleo e filtro do motor', 140.00),
('Alinhamento e balanceamento das 4 rodas', 160.00),
('Revisão completa do sistema de freios', 220.00),
('Diagnóstico eletrônico via scanner', 130.00),
('Troca do kit de embreagem', 480.00),
('Higienização e carga de gás do ar-condicionado', 190.00),
('Troca da correia dentada e tensor', 350.00),
('Limpeza do sistema de arrefecimento', 175.00),
('Revisão da suspensão dianteira', 260.00),
('Troca de velas e cabos de ignição', 150.00);

-- 7. Peca (10 registos)
INSERT INTO Peca (codigo, descricao, precoUnitario, estoqueAtual) VALUES
('OL-5W30-01', 'Óleo lubrificante sintético 5W30 (1L)', 48.00, 80),
('FLT-OL-02', 'Filtro de óleo do motor', 35.00, 50),
('FLT-AR-03', 'Filtro de ar do motor', 42.00, 45),
('PST-FR-04', 'Jogo de pastilhas de freio dianteiras', 125.00, 30),
('DSC-FR-05', 'Par de discos de freio ventilados', 240.00, 20),
('EMB-KT-06', 'Kit de embreagem (platô, disco e rolamento)', 620.00, 12),
('CRR-DT-07', 'Correia dentada reforçada', 95.00, 25),
('VLA-IG-08', 'Jogo de 4 velas de ignição', 110.00, 35),
('ADT-AR-09', 'Aditivo para radiador concentrado (1L)', 38.00, 60),
('AMT-DT-10', 'Par de amortecedores dianteiros', 430.00, 16);

-- 8. OrdemServico (10 registos
show columns from OrdemServico;
alter table  OrdemServico
	rename column statuOs to statusOs;

INSERT INTO OrdemServico (idVeiculo, idMecanicoResponsavel, dataAbertura, dataConclusao, statusOs, observacoes) VALUES
(1, 6, '2026-12-01 08:30:00', '2026-12-01 11:00:00', 'Concluida', 'Revisão de troca de óleo e filtros'),
(2, 2, '2026-12-02 09:15:00', '2026-12-02 14:20:00', 'Concluida', 'Ruído ao frear em baixa velocidade'),
(3, 4, '2026-12-03 10:00:00', NULL, 'Em Execucao', 'Luz da injeção acesa no painel'),
(4, 8, '2026-12-04 13:40:00', '2026-12-04 16:00:00', 'Concluida', 'Alinhamento, balanceamento e revisão de freios'),
(5, 3, '2026-12-05 08:00:00', NULL, 'Aguardando Peca', 'Embreagem patinando em subidas'),
(6, 5, '2026-12-06 14:10:00', '2026-12-06 16:45:00', 'Concluida', 'Ar-condicionado sem resfriar adequadamente'),
(7, 7, '2026-12-07 07:50:00', NULL, 'Em Execucao', 'Manutenção preventiva da frota'),
(8, 1, '2026-12-08 09:30:00', '2026-12-08 12:30:00', 'Concluida', 'Troca de correia dentada e velas'),
(9, 9, '2026-12-09 11:00:00', '2026-12-09 15:10:00', 'Concluida', 'Superaquecimento leve no trânsito urbano'),
(10, 6, '2026-12-10 15:00:00', NULL, 'Aberta', 'Check-up geral do furgão de entregas');

-- 9. OS_Servico (10 registos)
INSERT INTO OS_Servico (idOS, idServico, quantidade, valorCobrado) VALUES
(1, 1, 1, 140.00),
(2, 3, 1, 220.00),
(3, 4, 1, 130.00),
(4, 2, 1, 160.00),
(4, 3, 1, 220.00),
(5, 5, 1, 480.00),
(6, 6, 1, 190.00),
(7, 1, 1, 140.00),
(8, 7, 1, 350.00),
(9, 8, 1, 175.00);

-- 10. OS_Peca (10 registos)
INSERT INTO OS_Peca (idOS, idPeca, quantidade, precoUnitarioCobrado) VALUES
(1, 1, 4, 48.00),
(1, 2, 1, 35.00),
(1, 3, 1, 42.00),
(2, 4, 1, 125.00),
(2, 5, 1, 240.00),
(4, 4, 1, 125.00),
(5, 6, 1, 620.00),
(7, 1, 6, 48.00),
(8, 7, 1, 95.00),
(9, 9, 2, 38.00);