-- HU SLCOPRBA-2263 (SLCOPRBA-2266) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1582 (DT SP Batch)
-- ============================================================
-- dt_ctl_novedad_config.sql
-- Parametros del COPY por ambiente (ver 03_ddl_ctl_novedad_config en STRCT).
-- El ambiente lo da bdm_datos.parametros_proceso (parametro AMBIENTE).
-- Valores tomados de tf_rcncr_linea_ws5_btch_infra (locals.tf y tfvars) y de
-- tf_rcncr_linea_ws5_infra (iam-redshift.tf):
--   bureau-copy  BURoleFor-<stage Batch>-<cuenta Batch>-rcncr-ws5-redshift-bureau-copy
--   copy-xacct   BURoleFor-<stage Reconocer>-<cuenta Reconocer>-rcncr-ws5-redshift-copy-xacct
--   bucket       <stage Reconocer>-<cuenta Reconocer>-rcncr-ws5-triggers-reconocer-s3
-- Stages: DEV dev/dev, QA qa/qa, DEMO stg/stg, PROD prd (Batch) / pro (Reconocer).
-- Se despliegan las 4 filas en todos los ambientes; el SP usa solo las del
-- suyo y comprueba la cuenta con CURRENT_AWS_ACCOUNT.
-- Idempotente: DELETE de los parametros del COPY + INSERT.
-- ============================================================

DELETE FROM bdm_datos.ctl_novedad_config
WHERE parametro IN ('aws_account_id', 'iam_role_copy', 'bucket_novedades');

INSERT INTO bdm_datos.ctl_novedad_config (ambiente, parametro, valor) VALUES
  ('DESARROLLO', 'aws_account_id',   '651706752126'),
  ('DESARROLLO', 'iam_role_copy',    'arn:aws:iam::651706752126:role/BURoleFor-dev-651706752126-rcncr-ws5-redshift-bureau-copy,arn:aws:iam::647096294147:role/BURoleFor-dev-647096294147-rcncr-ws5-redshift-copy-xacct'),
  ('DESARROLLO', 'bucket_novedades', 'dev-647096294147-rcncr-ws5-triggers-reconocer-s3'),
  ('QA', 'aws_account_id',   '124355679563'),
  ('QA', 'iam_role_copy',    'arn:aws:iam::124355679563:role/BURoleFor-qa-124355679563-rcncr-ws5-redshift-bureau-copy,arn:aws:iam::667397050561:role/BURoleFor-qa-667397050561-rcncr-ws5-redshift-copy-xacct'),
  ('QA', 'bucket_novedades', 'qa-667397050561-rcncr-ws5-triggers-reconocer-s3'),
  ('DEMO', 'aws_account_id',   '311141534073'),
  ('DEMO', 'iam_role_copy',    'arn:aws:iam::311141534073:role/BURoleFor-stg-311141534073-rcncr-ws5-redshift-bureau-copy,arn:aws:iam::453645298399:role/BURoleFor-stg-453645298399-rcncr-ws5-redshift-copy-xacct'),
  ('DEMO', 'bucket_novedades', 'stg-453645298399-rcncr-ws5-triggers-reconocer-s3'),
  ('PRODUCCION', 'aws_account_id',   '324037294240'),
  ('PRODUCCION', 'iam_role_copy',    'arn:aws:iam::324037294240:role/BURoleFor-prd-324037294240-rcncr-ws5-redshift-bureau-copy,arn:aws:iam::696708350333:role/BURoleFor-pro-696708350333-rcncr-ws5-redshift-copy-xacct'),
  ('PRODUCCION', 'bucket_novedades', 'pro-696708350333-rcncr-ws5-triggers-reconocer-s3');
