-- HU SLCOPRBA-2263 (SLCOPRBA-2266) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1582 (DT SP Batch)
-- Rollback de dt_ctl_novedad_llave.sql
DELETE FROM bdm_datos.ctl_novedad_llave
WHERE tabla IN ('mat_info_basica', 'mat_info_ubicacion', 'mat_info_actividad_economica',
                'mat_ubicacion_agregada', 'mat_info_contactabilidad',
                'mat_info_punto_interes', 'mat_info_movilidad');
