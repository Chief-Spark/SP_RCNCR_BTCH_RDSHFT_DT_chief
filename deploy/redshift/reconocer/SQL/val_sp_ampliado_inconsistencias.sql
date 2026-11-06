SELECT 'bdm_tempo.tbl_ampliado_inconsistencias' AS tabla, '1000001' AS lote, COUNT(*) AS filas
FROM bdm_tempo.tbl_ampliado_inconsistencias
WHERE lote = '1000001';
