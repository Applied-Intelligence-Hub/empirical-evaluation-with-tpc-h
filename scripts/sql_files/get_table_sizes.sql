WITH metricas_tabelas AS (
    SELECT 
        c.oid,
        c.relname AS tabela,
        pg_relation_size(c.oid) AS bytes_dados,
        
        -- PK size
        COALESCE(
            (SELECT SUM(pg_relation_size(i.indexrelid))
             FROM pg_index i
             JOIN pg_constraint con ON con.conindid = i.indexrelid
             WHERE i.indrelid = c.oid AND con.contype = 'p'), 0
        ) AS bytes_pk,
        
        
        -- Other Indexes
        COALESCE(
            (SELECT SUM(pg_relation_size(i.indexrelid))
             FROM pg_index i
             LEFT JOIN pg_constraint con ON con.conindid = i.indexrelid AND con.contype IN ('p')
             WHERE i.indrelid = c.oid AND con.conindid IS NULL), 0
        ) AS bytes_outros_indices,
        
        -- Tamanho total da tabela
        pg_total_relation_size(c.oid) AS bytes_total
    FROM pg_class c
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE c.relkind = 'r'
      AND n.nspname NOT IN ('pg_catalog', 'information_schema')
),
resultado_unificado AS (
    -- List tables
    SELECT 
        1 AS ordem_bloco,
        tabela,
        bytes_dados,
        bytes_pk,
        bytes_outros_indices,
        bytes_total
    FROM metricas_tabelas

    UNION ALL

    -- Total Geral
    SELECT 
        0 AS ordem_bloco,
        'TOTAL GERAL' AS tabela,
        SUM(bytes_dados) AS bytes_dados,
        SUM(bytes_pk) AS bytes_pk,
        SUM(bytes_outros_indices) AS bytes_outros_indices,
        SUM(bytes_total) AS bytes_total
    FROM metricas_tabelas
)
-- Converte os valores para GB (1024^3)
SELECT 
    tabela,
   CONCAT(ROUND((bytes_dados::numeric / 1073741824), 2), ' GB') AS tamanho_dados,
    CONCAT(ROUND((bytes_pk::numeric / 1073741824), 2), ' GB') AS tamanho_pk,
	CONCAT(ROUND((bytes_outros_indices::numeric / 1073741824), 2), ' GB') AS tamanho_outros_indices,
    CONCAT(ROUND((bytes_total::numeric / 1073741824), 2), ' GB') AS tamanho_total_tabela
FROM resultado_unificado
ORDER BY 
    ordem_bloco ASC,      
    bytes_total DESC;     