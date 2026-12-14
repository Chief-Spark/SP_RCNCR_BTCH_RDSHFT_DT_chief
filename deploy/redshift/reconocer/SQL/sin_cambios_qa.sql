-- HU SLCOPRBA-1579 | Subtarea SLCOPRBA-1582 (DT)
-- Paquete DT neutralizado para el paso a QA (14-dic-2026).
-- No se despliega nada desde este repo: Jenkins puede incluirlo por la HU,
-- y este script deja la ejecucion sin efecto. UTF-8 sin BOM.
-- Consulta de solo lectura con nombre schema.objeto: el pipeline la necesita
-- para saber que esquema fotografiar (REDSHIFT:328 con un SELECT 1 a secas).
SELECT COUNT(*) AS filas FROM bdm_datos.ctl_novedad;
