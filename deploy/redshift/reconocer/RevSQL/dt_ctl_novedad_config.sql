-- HU SLCOPRBA-2263 (SLCOPRBA-2266) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1582 (DT SP Batch)
-- Rollback de dt_ctl_novedad_config.sql
DELETE FROM bdm_datos.ctl_novedad_config
WHERE parametro IN ('aws_account_id', 'iam_role_copy', 'bucket_novedades');
