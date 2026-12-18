use oficina;

-- corrigindo digitaçao
alter table OrdemServico
	rename column dataConculsao to dataConclusao;
    
-- 3. Adicionar quilometragem na abertura/atendimento da Ordem de Serviço:
ALTER TABLE OrdemServico
    ADD COLUMN quilometragem INT NULL AFTER dataConclusao;
    
-- 1. Se na tabela mecanico ficou 'especialista' em vez de 'especialidade':
ALTER TABLE mecanico
    CHANGE COLUMN especialista especialidade VARCHAR(80) NOT NULL;

-- 2. Remover largura de exibição em TINYINT (se quiser limpar o aviso 1681):
ALTER TABLE mecanico
    MODIFY COLUMN ativo TINYINT NOT NULL DEFAULT 1;


-- 4. Garantir valores não negativos em quantidade e valores monetários:
ALTER TABLE Peca
    ADD CONSTRAINT chk_peca_valores CHECK (precoUnitario >= 0 AND estoqueAtual >= 0);

ALTER TABLE Servico
    ADD CONSTRAINT chk_servico_preco CHECK (precoBase >= 0);

ALTER TABLE OS_Servico
    ADD CONSTRAINT chk_osservico_qtd_valor CHECK (quantidade > 0 AND valorCobrado >= 0);

ALTER TABLE OS_Peca
    ADD CONSTRAINT chk_ospeca_qtd_valor CHECK (quantidade > 0 AND precoUnitarioCobrado >= 0);