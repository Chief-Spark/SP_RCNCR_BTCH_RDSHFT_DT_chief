-- HU SLCOPRBA-2263 (SLCOPRBA-2266) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1582 (DT SP Batch)
-- ============================================================
-- dt_ctl_novedad_llave.sql
-- Las 7 tablas que se cargan y la llave del MERGE (DELTA) de cada una.
-- Llaves acordadas en docs/CONTRATO-REDSHIFT-BUREAU.md seccion 5
-- (tf_rcncr_linea_ws5_btch_infra). En mat_ubicacion_agregada varias columnas
-- de la llave pueden ser NULL: sp_cargar_novedad compara con COALESCE.
-- trae_persona: el UNLOAD agrega tipo_identificacion y numero_identificacion
-- tras el sk (d5 y d7).
-- Idempotente: DELETE de las mismas 7 filas + INSERT.
-- ============================================================

DELETE FROM bdm_datos.ctl_novedad_llave
WHERE tabla IN ('mat_info_basica', 'mat_info_ubicacion', 'mat_info_actividad_economica',
                'mat_ubicacion_agregada', 'mat_info_contactabilidad',
                'mat_info_punto_interes', 'mat_info_movilidad');

INSERT INTO bdm_datos.ctl_novedad_llave (tabla, llave, trae_persona) VALUES
  ('mat_info_basica',              'id',                         FALSE),
  ('mat_info_ubicacion',           'id',                         FALSE),
  ('mat_info_actividad_economica', 'info_basica_id,ciiu',        FALSE),
  ('mat_ubicacion_agregada',       'info_basica,tipo_identificacion,numero_identificacion,ubicacion_dato,ubicacion_codigodane,ubicacion_ciudad,ubicacion_departamento', FALSE),
  ('mat_info_contactabilidad',     'ubicacion_id',               TRUE),
  ('mat_info_punto_interes',       'id,ubicacion_id',            TRUE),
  ('mat_info_movilidad',           'id',                         FALSE);
