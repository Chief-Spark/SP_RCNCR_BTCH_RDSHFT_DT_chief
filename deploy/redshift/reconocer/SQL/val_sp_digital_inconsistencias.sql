SELECT 'bdm_tempo.tbl_digital_inconsistencias' AS tabla, '1000001' AS lote, COUNT(*) AS filas
FROM bdm_tempo.tbl_digital_inconsistencias
WHERE lote = '1000001';
