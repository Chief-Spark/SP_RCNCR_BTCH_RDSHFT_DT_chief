SELECT 'bdm_tempo.tbl_avanzado_inconsistencias' AS tabla, '1000001' AS lote, COUNT(*) AS filas
FROM bdm_tempo.tbl_avanzado_inconsistencias
WHERE lote = '1000001';
