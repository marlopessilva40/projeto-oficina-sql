## Organização do Repositório

* `oficina_eer.mwb` e `oficina_eer.png` – Diagrama EER do MySQL Workbench e exportação em imagem.
* `01_create.sql` – Scripts DDL de criação do banco e das tabelas.
* `02_correcoes.sql` – Ajustes estruturais com `ALTER TABLE` (incluindo `marca` em `veiculo`, `dataConclusao` e `statusOs` em `ordemservico`).
* `03_insert.sql` – Carga inicial com 10 registros por tabela para testes.
* `04_queries_simples.sql` – Consultas diretas com `SELECT`, `WHERE`, `ORDER BY` e agregações básicas.
* `05_queries_join.sql` – Consultas com `INNER JOIN`, `GROUP BY`, `HAVING`, atributos derivados e `GROUP_CONCAT`.

## Como Executar no MySQL Workbench

1. Execute `01_create.sql`.
2. Aplique `02_correcoes.sql`.
3. Rode `03_insert.sql`.
4. Valide os resultados com `04_queries_simples.sql` e `05_queries_join.sql`.