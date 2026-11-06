SELECT 'bdm_tempo.tbl_conocimiento_cliente_sin_datos' AS tabla, '1000001' AS lote, COUNT(*) AS filas
FROM bdm_tempo.tbl_conocimiento_cliente_sin_datos
WHERE lote = '1000001';
