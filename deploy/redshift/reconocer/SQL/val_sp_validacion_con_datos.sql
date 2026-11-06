SELECT 'bdm_tempo.tbl_validacion_con_datos' AS tabla, '1000001' AS lote, COUNT(*) AS filas
FROM bdm_tempo.tbl_validacion_con_datos
WHERE lote = '1000001';
