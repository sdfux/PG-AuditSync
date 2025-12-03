--
-- PostgreSQL database cluster dump
--

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE postgres;
ALTER ROLE postgres WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;
CREATE ROLE replicator_user;
ALTER ROLE replicator_user WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:sRot/aFxt/AiRuJ8LZ4++w==$/IgNANtAUHduwb4Fnyr/rP75SB3ESzeSrxwSrm6Fbpo=:LDOgs/7tg21Hxq7RXxJj8epiMqs12EgBXiLvuYhlu0g=';

--
-- User Configurations
--








--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

-- Dumped from database version 15.8 (Debian 15.8-1.pgdg100+1)
-- Dumped by pg_dump version 15.8 (Debian 15.8-1.pgdg100+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- PostgreSQL database dump complete
--

--
-- Database "d" dump
--

--
-- PostgreSQL database dump
--

-- Dumped from database version 15.8 (Debian 15.8-1.pgdg100+1)
-- Dumped by pg_dump version 15.8 (Debian 15.8-1.pgdg100+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: d; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE d WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'C.UTF-8';


ALTER DATABASE d OWNER TO postgres;

\connect d

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- PostgreSQL database dump complete
--

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

-- Dumped from database version 15.8 (Debian 15.8-1.pgdg100+1)
-- Dumped by pg_dump version 15.8 (Debian 15.8-1.pgdg100+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: bloquear_cambios(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.bloquear_cambios() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Bloquear cambios cuando el id sea igual a 1
    IF OLD.id = 1 THEN
        RAISE EXCEPTION 'No se puede actualizar la fila con id = 1';
    END IF;

    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    END IF;
    
    -- Permitir cambios para las demás filas
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.bloquear_cambios() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: table_primary_keys; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.table_primary_keys (
    table_schema text,
    table_name text,
    column_name text,
    data_type text,
    database text
);


ALTER TABLE public.table_primary_keys OWNER TO postgres;

--
-- Data for Name: table_primary_keys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.table_primary_keys (table_schema, table_name, column_name, data_type, database) FROM stdin;
comisionistas	coprospectos	id	integer	cero
public	comision_grales	sec	bigint	extrajudicial
ahorro	ahabonos_cuentas_referenciadas	id	bigint	cero
ahorro	ahaclaracion_cargos_aut	id	integer	cero
ahorro	ahaclaracion_cargos_rec	id	integer	cero
ahorro	ahaclaracion_documento	id	integer	cero
ahorro	ahaclaracion_estatus	id	integer	cero
ahorro	ahaclaracion_movimientos	id	integer	cero
ahorro	ahaclaracion_pagos_aut	id	integer	cero
ahorro	ahaclaracion_reporteinfo	id	integer	cero
ahorro	ahacumulado_mensual_cuentas	id	bigint	cero
ahorro	ahacumulado_mensual_cuentas_historico	id	bigint	cero
ahorro	ahahorro_edocuenta	id	integer	cero
ahorro	ahahorro_edocuenta_detalle	id	integer	cero
ahorro	ahauditoria	id	bigint	cero
ahorro	ahauditoria_plasticos	ahauditoria_id	bigint	cero
ahorro	ahautorizacion_terceros	id	bigint	cero
ahorro	ahbanco_transaccion	id	integer	cero
ahorro	ahbase_datos_expediente	id	bigint	cero
ahorro	ahbase_datos_representante_legal	id	integer	cero
ahorro	ahcomisiones	id	bigint	cero
ahorro	ahconceptos_cobro	id	integer	cero
ahorro	ahconceptos_pld	id	integer	cero
ahorro	ahconvenios_archivos	id	integer	cero
ahorro	ahconvenios_parametros	id	integer	cero
ahorro	ahcuenta_comisiones	id	bigint	cero
ahorro	ahcuenta_convenios	id	integer	cero
ahorro	ahcuenta_convenios_contactos	id	integer	cero
ahorro	ahcuentas	id	integer	cero
ahorro	ahcuentas_ahorro_datos	id	integer	cero
ahorro	ahcuentas_beneficiarios	id	integer	cero
ahorro	ahcuentas_beneficiarios_detalle	id	bigint	cero
ahorro	ahcuentas_bitacoras	id_bitacora	integer	cero
ahorro	ahcuentas_canceladas	id	integer	cero
ahorro	ahcuentasnoincoming	cuenta_id	integer	cero
ahorro	ahcuentas_pld	id	integer	cero
ahorro	ahcuentas_referenciadas	id	bigint	cero
ahorro	ahcuentas_referenciadas_acumulados	id	integer	cero
ahorro	ahcuentas_referenciadas_acumulados_historico	id	integer	cero
ahorro	ahcuentas_referenciadas_bitacora	id	integer	cero
ahorro	ahcuentas_referenciadas_datos	id	bigint	cero
ahorro	ahcuentas_referenciadas_expediente	id	integer	cero
ahorro	ahcuentas_referenciadas_representantes	id	integer	cero
ahorro	ahcuentas_registro_cts	id	integer	cero
ahorro	ahcuentas_relacion_grupo_ahorro	id	integer	cero
ahorro	ahcuentas_representantes	id	integer	cero
ahorro	ahcuentas_saldos	id	integer	cero
ahorro	ahcuentas_terceros	id	bigint	cero
ahorro	ahcuentas_whitelist	id	integer	cero
ahorro	ahcuentas_whitelist_bitacora	id	integer	cero
ahorro	ahdatos_carga_grupo_deposito_plan_ahorro	id	integer	cero
ahorro	ahdatos_carga_grupo_plan_ahorro	id	integer	cero
ahorro	ahdatos_parametros_grupo	id	integer	cero
ahorro	ahdatos_parametros_grupo_deposito	id	integer	cero
ahorro	ahdoctos_contratacion	id	integer	cero
ahorro	ahdoctos_contratacion_producto	id	integer	cero
ahorro	ahestatus	id	integer	cero
ahorro	ahetapas_validacion	id	integer	cero
ahorro	ahexpedientes_ftp_pblus	id	integer	cero
ahorro	ahgeneracion_rendimientos	id	integer	cero
ahorro	ahgrupo_ahorro	id	integer	cero
ahorro	ahgrupo_ahorro_depositos	id	integer	cero
ahorro	ahgrupo_ahorro_depositos_alertas	id	integer	cero
ahorro	ahgrupo_ahorro_depositos_detalle	id	integer	cero
ahorro	ahgrupo_ahorro_detalle	id	integer	cero
ahorro	ahministra_aho_deb	id	integer	cero
ahorro	ahmotivo_cambio_nip	id	integer	cero
ahorro	ahnotificacion_mov_ahorro	id	bigint	cero
ahorro	ahnotificacion_mov_ahorro_estatus	id	bigint	cero
ahorro	ahnotificacion_mov_ahorro_historico	id	bigint	cero
ahorro	ahplazas_clabe	id	bigint	cero
ahorro	ahprovision_rendimientos	id	integer	cero
ahorro	ahrangos_tasa_rendimiento	id	integer	cero
ahorro	ahrazones_bloqueo_desbloqueo_dock	id	integer	cero
ahorro	ahrazones_denegacion_dock	id	integer	cero
ahorro	ahrequisitos_ahorro	id	integer	cero
ahorro	ahrequisitos_ahorro_historico	id	integer	cero
ahorro	ahsaldo_congelado	id_ahsaldo_congelado	integer	cero
ahorro	ahsaldos_cuentas_comprobado	id	bigint	cero
ahorro	ahsaldos_cuentas_corte	id	bigint	cero
ahorro	ahsolicitud_cambio_nip	id	integer	cero
ahorro	ahspei_incoming	id_ahspei_incoming	integer	cero
ahorro	ahspei_outgoing	id_ahspei_outgoing	integer	cero
ahorro	ahtipo_clientes	id	bigint	cero
ahorro	ahtipo_cuenta	id	bigint	cero
ahorro	ahtipo_identificacion	id	integer	cero
ahorro	ahtipos_transacciones	id	integer	cero
ahorro	ahtrafico_terceros	id	bigint	cero
ahorro	ahtrafico_terceros_detalle	id	bigint	cero
ahorro	ahtransacciones_cuentas	id	integer	cero
ahorro	ahtransacciones_cuentas_eliminadas	id	integer	cero
ahorro	ahtraspasos_cuentas	id	integer	cero
ahorro	ahtraspasos_cuentas_polizas	id	bigint	cero
ahorro	ahudis_nivelcuenta	id	bigint	cero
ahorro	ahvalor_dato	ahvalor_dato_id	bigint	cero
ahorro	cuentas_notificacion_epica	id	integer	cero
ahorro	geolocalizacion_ahtransacciones_cuentas	id	bigint	cero
ahorro	logs_procedures	id_log	integer	cero
ahorro	wh_notificaciones	wh_notificacion_id	bigint	cero
ahorro	wh_notificaciones_historico	wh_notificacion_id	bigint	cero
ahorro	wh_notificaciones_status_envio	id	integer	cero
ahorro_respaldo	ahtransacciones_cuentas	id	integer	cero
ahorro_tardio	ahtransacciones_cuentas	id	integer	cero
ahorro_temprano	ahtransacciones_cuentas	id	integer	cero
autorizaciones	auaut_pend	id	bigint	cero
autorizaciones	auaut_pen_mul	id	integer	cero
autorizaciones	aucat_clasificaciones	id	integer	cero
autorizaciones	aucat_subclasificaciones	id	integer	cero
autorizaciones	aucomi_mancu	id	integer	cero
autorizaciones	aucomites	id	integer	cero
autorizaciones	auestatus	id	integer	cero
autorizaciones	aufacult_comi	id	integer	cero
autorizaciones	auhisto_aut_pend	id	bigint	cero
autorizaciones	auparticipacion	id	integer	cero
autorizaciones	autautorizacionespendientes	id	integer	cero
autorizaciones	autipo_ope_facul	id	integer	cero
autorizaciones	autipo_opera	id	integer	cero
autorizaciones	autreglasnegocio	id	integer	cero
banca	baalertas_saldos_enviadas	id	integer	cero
banca	baalertas_solicitante	id	integer	cero
banca	babusquedas	id	integer	cero
banca	bacat_alertas	id	integer	cero
banca	bacat_servicios_validacion	id	integer	cero
banca	bacat_tipos_transaccion	id	integer	cero
banca	badomiciliacion	id	integer	cero
banca	baejecuciones_pendientes	id	integer	cero
banca	baestatus_domiciliacion	id	integer	cero
banca	baestatus_ejecuciones	id	integer	cero
banca	baestatus_operaciones_recurrentes	id	integer	cero
banca	baestatus_pagos_domiciliacion	id	integer	cero
banca	baestatus_transacciones_programadas	id	integer	cero
banca	bagrupos_transacciones	id	integer	cero
banca	bahistorico_transacciones_programadas	id	integer	cero
banca	balimites_tarjetas	id	integer	cero
banca	baoperaciones_recurrentes	id	integer	cero
banca	bapagos_domiciliacion	id	integer	cero
banca	baregistros_grupos_transacciones	id	integer	cero
banca	batasa_cambio_moneda	id	integer	cero
banca	batipos_limites_tarjeta	id	integer	cero
banca	batransacciones_programadas	id	integer	cero
banca	bavalidaciones_servicios	id	integer	cero
codi	aviso_procesamiento_codi	id	integer	cero
codi	avisos_procesamiento	id	integer	cero
codi	bitacora_procesamiento	id	integer	cero
codi	cambio_pass	id	integer	cero
codi	cat_operacion_ejecutada	id	integer	cero
codi	cobros_generados	id	integer	cero
codi	cobros_nopresenciales_generados	id	integer	cero
codi	cocalificaciones	id	integer	cero
codi	copreguntas	id	integer	cero
codi	cotemas	id	integer	cero
codi	cuentas_codi	id	integer	cero
codi	cuentas_codi_historico	id	integer	cero
codi	detalle_solicitud_mensajes_cobro	id	integer	cero
codi	devoluciones_generadas	id	integer	cero
codi	estatus_cobros	id	integer	cero
codi	estatus_pagos	id	integer	cero
codi	estatus_registro_codi	id	integer	cero
codi	estatus_validacion_cuentas	id	integer	cero
codi	favoritos_transferencias	id	integer	cero
codi	instituciones	id	integer	cero
codi	lista_blanca_transferencias	id	integer	cero
codi	notificaciones_cuentas	id	integer	cero
codi	onboardings_ejecutados	id	integer	cero
codi	operaciones_bitacora	id	integer	cero
codi	operaciones_ejecutadas	id	integer	cero
codi	pagos_generados	id	integer	cero
codi	registro_ahorro_codi	id	integer	cero
codi	registro_appomision_req	id	integer	cero
codi	registro_appomision_resp	id	integer	cero
codi	registro_codi	id	integer	cero
codi	registro_inicial_req	id	integer	cero
codi	registro_inicial_resp	id	integer	cero
codi	registro_servicios_digitales	id	integer	cero
codi	registro_subsecuente_req	id	integer	cero
codi	registro_subsecuente_resp	id	integer	cero
codi	respuesta_avisos_procesamiento	id	integer	cero
codi	solicitud_cambio_nip	id	integer	cero
codi	solicitud_mensajes_cobro	id	integer	cero
codi	spei_instituciones	id_institucion	integer	cero
codi	tipo_cobro	id	integer	cero
codi	tipo_cuenta	id	integer	cero
codi	tipo_cuenta_codi	id	integer	cero
codi	tipo_de_pago	id	integer	cero
codi	token_cambio_pass	id	integer	cero
codi	url_asp	id	integer	cero
codi	url_codi	id	integer	cero
codi	valores_properties	id	integer	cero
codi	valores_properties_iniciales	id	integer	cero
codi	vendedores	id	integer	cero
codi	versiones	versiones_id	integer	cero
comisionistas	auditoria_bloqueo_comisionistas	id	integer	cero
comisionistas	coadministrador_comisionistas	id	integer	cero
comisionistas	cobitacora_tmp	id	integer	cero
comisionistas	cobit_acumulados	id	integer	cero
comisionistas	cobit_aumento_limites_asesores	id	integer	cero
comisionistas	cobit_operaciones_portales	id	integer	cero
comisionistas	cobit_servicio_depositos_vf	id	integer	cero
comisionistas	cobit_token_enviados	id	integer	cero
comisionistas	cocat_destino_token	id	integer	cero
comisionistas	cocat_operaciones_contratadas	id	integer	cero
comisionistas	cocat_operaciones_portales	id	integer	cero
comisionistas	cocomisionistas_colonias	id	integer	cero
comisionistas	coconf_limites_asesores	id	integer	cero
comisionistas	codepositos_asesores	id	integer	cero
comisionistas	codepositos_bolson	id	integer	cero
comisionistas	coetapas_tipos_movimientos	id	integer	cero
comisionistas	cohistorico_tokens	id	integer	cero
comisionistas	cohorarios_operacion	id	integer	cero
comisionistas	coinfo_prestamos	id	integer	cero
comisionistas	coinfo_prestamos_det	id	integer	cero
comisionistas	colimites_montos	id	integer	cero
comisionistas	colimites_montos_asesores	id	integer	cero
comisionistas	comontos_acumulados	id	integer	cero
public	modulos	id_modulo	smallint	extrajudicial
comisionistas	comontos_acumulados_asesor	id	integer	cero
comisionistas	comovimientos	id	integer	cero
comisionistas	comovimientos_bolson	id	integer	cero
comisionistas	comovimientos_detalles	id	integer	cero
comisionistas	comovimientos_validado	id	integer	cero
comisionistas	cooperaciones_contratadas	id	integer	cero
comisionistas	copadron_comisionistas	id	integer	cero
comisionistas	copadron_log	id	integer	cero
comisionistas	cosaldos_cierre_asesores	id	integer	cero
comisionistas	coservicios_codigos	id	bigint	cero
comisionistas	coservicios_empresas	id	bigint	cero
comisionistas	coservicios_montos	id	bigint	cero
comisionistas	cotipos_dispositivos	id	integer	cero
comisionistas	cotipos_movimientos	id	integer	cero
comisionistas	cousuarios	id	integer	cero
comisionistas	cousuarios_portales	id	integer	cero
comisionistas	tiendas_comisionista	id	integer	cero
comisionistas	transacciones_comisionista	id	bigint	cero
credito	craudit_cambio_esquema	id	integer	cero
credito	craudit_comisiones	id	integer	cero
credito	crauditoria	id	integer	cero
credito	crauditoria_calculos	id	integer	cero
credito	crcal_int_cre	id	integer	cero
credito	crcatalogo_estatus_procesa_pagos	id	integer	cero
credito	crcat_esquemas_cobro	id	integer	cero
credito	crconceptos_cobro	id	integer	cero
credito	crconceptos_cobro_cred	id	integer	cero
credito	crconceptos_condonacion	id	integer	cero
credito	crcreditos	id	integer	cero
credito	crcronograma	id	integer	cero
credito	crcronograma_det	id	integer	cero
credito	crcronograma_detalle_anterior	id	integer	cero
credito	crdatos_adicionales_linea	id	integer	cero
credito	crdatos_credito	id	integer	cero
credito	crdatos_disposiciones	id	integer	cero
credito	crdestinos	id	integer	cero
credito	crdetalle_cronograma_liquidacion	id	integer	cero
credito	crdetalle_liquidacion	id	integer	cero
credito	crdetalle_pagos	id	integer	cero
credito	crdisposiciones	id	integer	cero
credito	crdoctos_contratacion	id	integer	cero
credito	crdoctos_contratacion_esquema	id	integer	cero
credito	crdoctos_contratacion_producto	id	integer	cero
credito	crdocumentos	id	integer	cero
credito	cresquema_cobro	id	integer	cero
credito	crestatus_cartera	id	integer	cero
credito	crestatus_disposiciones	id	integer	cero
credito	crestatus_pago	id	integer	cero
credito	crestatus_validacion	id	integer	cero
credito	crexcluir_validacion_disposicion	id	integer	cero
credito	crfechas_gracia	id	integer	cero
credito	crfondo_reserva	id	integer	cero
credito	crgarantias_pagadas	id	bigint	cero
credito	crgrupos_riesgo_comun	id_grupo_riesgo	integer	cero
credito	crgrupos_riesgo_integrantes	id_integrante_grupo	integer	cero
credito	crpagos	id	integer	cero
credito	crpenalizacion_disposicion	id	integer	cero
credito	crprocesa_pagos	id	integer	cero
credito	crprocesa_pagos_spei	id	integer	cero
credito	crrangos_clasificacion	id	integer	cero
credito	crrequisitos_credito	id	integer	cero
credito	crrequisitos_credito_historico	id	integer	cero
credito	crrespaldo_cronograma_det	id	integer	cero
credito	crresumen	id	integer	cero
credito	crsaldo_cartera_actual	id	integer	cero
credito	crsaldos_diarios_cartera	id	integer	cero
credito	crtipos_cargo	id	integer	cero
credito	crtipos_disposiciones	id	integer	cero
credito	crtipos_mov	id	integer	cero
credito	crverificacion_cumplimiento	id	integer	cero
informacion_financiera	ifbitacora_redis	id	integer	cero
informacion_financiera	ifbolsa_semanal	id	integer	cero
informacion_financiera	ifbolsa_semanal_historico	id	integer	cero
informacion_financiera	ifbolsa_semanal_sucursal	id	integer	cero
informacion_financiera	ifcalidadorigen	id	integer	cero
informacion_financiera	ifcat_bolsa_sucursal	id	integer	cero
informacion_financiera	ifcomision_colocacion_sucursal	id	integer	cero
informacion_financiera	ifcomisiones_colocacion	id	integer	cero
informacion_financiera	ifconf_bolsa_semanal	id	integer	cero
informacion_financiera	ifempleado_tipo_operacion	id	integer	cero
informacion_financiera	ifestatus_asig	id	integer	cero
informacion_financiera	iffactores	id	integer	cero
informacion_financiera	iffactores_puesto	id	integer	cero
informacion_financiera	iffactor_puesto_columna	id	integer	cero
informacion_financiera	ifhistorico_meta_captacion	id	integer	cero
informacion_financiera	ifhistorico_meta_redisposiciones	id	integer	cero
informacion_financiera	ifhistorico_nuevos_monto	id	integer	cero
informacion_financiera	ifhistorico_nuevos_numero	id	integer	cero
informacion_financiera	ifind_cartera_asesor_mensual	id	bigint	cero
informacion_financiera	ifind_cartera_producto_mensual	id	bigint	cero
informacion_financiera	ifind_clientes_suc_mensual	id	bigint	cero
informacion_financiera	ifind_cobranza_cartera_mensual	id	bigint	cero
informacion_financiera	ifind_colocacion_cartera_mensual	id	bigint	cero
informacion_financiera	ifind_colocacion_redis_mensual	id	bigint	cero
informacion_financiera	ifind_meta_colocacion_suc_mensual	id	integer	cero
informacion_financiera	ifind_saldos_cartera_mensual	id	bigint	cero
informacion_financiera	ifind_traspasos_cartera_mensual	id	bigint	cero
informacion_financiera	ifind_variacion_cartera_mensual	id	bigint	cero
informacion_financiera	ifmeta_captacion	id	integer	cero
informacion_financiera	ifmeta_colocacion_sucursal	id	integer	cero
public	promotores	id	smallint	extrajudicial
informacion_financiera	ifmeta_nuevos_monto	id	integer	cero
informacion_financiera	ifmeta_nuevos_numero	id	integer	cero
informacion_financiera	ifmeta_redisposiciones	id	integer	cero
informacion_financiera	iforiginacionmetas	id	integer	cero
informacion_financiera	ifprog_asig_cartera	id	integer	cero
informacion_financiera	ifprog_asig_cartera_historico	id	integer	cero
informacion_financiera	ifpuestoexpmeta	id	integer	cero
informacion_financiera	ifrangos_cumplimiento	id	integer	cero
informacion_financiera	ifreporte_semana_datos	id	integer	cero
informacion_financiera	iftipo_operacion	id	integer	cero
informacion_financiera	iftipos_cumplimiento	id	integer	cero
juicios	juauditoria	id	integer	cero
juicios	juavances_proc	id	integer	cero
juicios	jucatalogos	id	integer	cero
juicios	jucomentarios_avances	id	integer	cero
juicios	judemandados	id	integer	cero
juicios	judocumentos	id	integer	cero
juicios	jujuicios	id	integer	cero
juicios	jujuzgados	id	integer	cero
juicios	jurel_garantias	id	integer	cero
juicios	jutipo_juzgados	id	integer	cero
juicios	jutipos_avance_procesal	id	integer	cero
juicios	jutipos_juicio	id	integer	cero
mantenimiento	ahconf_trasp_db	id	integer	cero
mantenimiento	ahconf_trasp_hist	id	integer	cero
mantenimiento	ahconf_trasp_hist_prog	id	bigint	cero
mantenimiento	ahconf_trasp_hist_tablas	id	integer	cero
mensajeria	meprogramacion_diaria	id	integer	cero
mensajeria	metipo_envio_msj	id	integer	cero
nucleocentral	cat_canal_aplicacion	id	integer	cero
nucleocentral	cat_canal_cuenta	id	integer	cero
nucleocentral	ncalertas	id	bigint	cero
nucleocentral	ncaplicativo	id	bigint	cero
nucleocentral	ncarea	id	bigint	cero
nucleocentral	ncbanco	id	bigint	cero
nucleocentral	ncbitacora	id	integer	cero
nucleocentral	nccalend_oper	id	bigint	cero
nucleocentral	nccanal	id	bigint	cero
nucleocentral	nccargos	id	bigint	cero
nucleocentral	ncciudad	id	bigint	cero
nucleocentral	nccolonia	id	bigint	cero
nucleocentral	nccomisionista	id	bigint	cero
nucleocentral	nccomo_entero	id	bigint	cero
nucleocentral	nccompaniatel	id	bigint	cero
nucleocentral	ncconceptos	id	integer	cero
nucleocentral	ncconceptos_detalles	id	integer	cero
nucleocentral	ncconceptos_procesos	id	bigint	cero
nucleocentral	nccuentasbancarias	id	bigint	cero
nucleocentral	ncdias_frecuencias_pago	id	integer	cero
nucleocentral	ncdocumentos	id	integer	cero
nucleocentral	ncempleado	id	bigint	cero
nucleocentral	ncempresa	id	bigint	cero
nucleocentral	ncequipo	id	bigint	cero
nucleocentral	ncestado	id	bigint	cero
nucleocentral	ncestado_civil	id	bigint	cero
nucleocentral	ncestatus	id	bigint	cero
nucleocentral	ncestimp	id	bigint	cero
nucleocentral	ncestructuraimp	id	bigint	cero
nucleocentral	ncforma_pago	id	bigint	cero
nucleocentral	ncfrecuencias_pago	id	integer	cero
nucleocentral	ncfrecuencias_pago_comision	id	integer	cero
nucleocentral	ncgrado_estudio	id	bigint	cero
nucleocentral	ncgrupos_conceptos	id	integer	cero
nucleocentral	ncidentificadores_referencias	id	integer	cero
nucleocentral	nclocalidad	id	bigint	cero
nucleocentral	nclocalidades_bloqueadas	id	integer	cero
nucleocentral	ncmenus	id	integer	cero
nucleocentral	ncmodulos	id	integer	cero
nucleocentral	ncmoneda	id	bigint	cero
nucleocentral	ncmontos_productos	id	integer	cero
nucleocentral	ncmunicipio	id	bigint	cero
nucleocentral	ncnacionalidad	id	bigint	cero
nucleocentral	ncocupaciones	id	bigint	cero
nucleocentral	ncpais	id	bigint	cero
nucleocentral	ncparametros_procesos	id	bigint	cero
nucleocentral	ncperiodicidad_comisiones	id	integer	cero
nucleocentral	ncposicionglobalah	id	integer	cero
nucleocentral	ncposicionglobalcr	id	integer	cero
nucleocentral	ncposicionglobalin	id	integer	cero
nucleocentral	ncposicionglobalse	id	integer	cero
nucleocentral	ncprocesos_automaticos	id	bigint	cero
nucleocentral	ncproducto	id	bigint	cero
nucleocentral	ncprofesion	id	bigint	cero
nucleocentral	ncpromociones	id	integer	cero
nucleocentral	ncpuesto	id	bigint	cero
nucleocentral	ncrango_dias_frecuencia_pago	id	integer	cero
nucleocentral	ncrecep_pago	id	bigint	cero
nucleocentral	ncregion	id	bigint	cero
nucleocentral	ncrelaciones	id	integer	cero
nucleocentral	ncsectores	id	integer	cero
nucleocentral	ncsucursal	id	bigint	cero
nucleocentral	ncsucursal_datos	id	bigint	cero
nucleocentral	nctipo_cambio	id	bigint	cero
nucleocentral	nctipo_cliente	id	bigint	cero
nucleocentral	nctipo_producto	id	bigint	cero
nucleocentral	nctiporeenvios	id	integer	cero
nucleocentral	nctipos_bitacora	id	integer	cero
nucleocentral	nctipotelefono	id	bigint	cero
nucleocentral	nczonas	id	bigint	cero
personas	NcColonias	id	bigint	cero
personas	NcPosicionGlobal	id	bigint	cero
personas	NcSucursal	id	bigint	cero
personas	NcTipoTel	id	bigint	cero
personas	peActividades	id	bigint	cero
personas	PeActLaboral	idEmpresa	bigint	cero
personas	PeAuditoria	id	bigint	cero
personas	PeAutorizacionesRequisitos	id	bigint	cero
personas	PeCalifInstCred	id	bigint	cero
personas	PeCompaniaTel	id	bigint	cero
personas	PeConvenio	id	bigint	cero
personas	PeDatosAdicionales	id	bigint	cero
personas	PeDatosPersonales	id	bigint	cero
personas	PeDatos_Personalidad	id	integer	cero
personas	PeDatosPMoral	id	bigint	cero
personas	PeDireccion	id	bigint	cero
personas	PeDireUbic	id	bigint	cero
personas	PeDocumentosPers	id	bigint	cero
personas	PeEmpresa	id	bigint	cero
personas	PeEmpresaRet	id	bigint	cero
personas	PeEstablecimiento	id	bigint	cero
personas	PeExpendiente	id	bigint	cero
personas	PeFacultad	id	bigint	cero
personas	PeFederatario	id	bigint	cero
personas	PeFrPagoRet	id	bigint	cero
personas	PeGiro	id	bigint	cero
personas	PeIAlfresco	id	bigint	cero
personas	PeIdentificacion	id	bigint	cero
personas	PeInfoLaboral	id	bigint	cero
personas	PeInstCrediticia	id	bigint	cero
personas	PeInvolucrados	id	bigint	cero
personas	PeModoContacto	id	bigint	cero
personas	PeNombreAlternativo	id	bigint	cero
personas	PeParentezco	id	bigint	cero
personas	PePersona	id	bigint	cero
personas	PeProv_Conv	id	bigint	cero
personas	PeProveedor	id	bigint	cero
personas	PePuestos	id	bigint	cero
personas	PeRama	id	bigint	cero
personas	PeRequisitos	id	bigint	cero
personas	PeRet_Conv	id	bigint	cero
personas	PeRolHogar	id	bigint	cero
personas	PeRolPersona	id	bigint	cero
personas	PeSector	id	bigint	cero
personas	PeSituacion	id	bigint	cero
personas	PeTelefono	id	bigint	cero
personas	PeTipoCliente	id	bigint	cero
personas	PeTipoCorreo	id	bigint	cero
personas	PeTipoDocumento	id	bigint	cero
personas	PeTipoDocumentoPers	id	bigint	cero
personas	PeTipoIdentificacion	id	bigint	cero
personas	PeTipoInvolucrados	id	bigint	cero
personas	PeTipoNumeracion	id	bigint	cero
personas	PeTipoPersona	id	bigint	cero
personas	PeTipoSociedad	id	bigint	cero
personas	PeTipoTel	id	bigint	cero
personas	PeTipoUbicacion	id	bigint	cero
plasticos	pladministracion_pan	id	bigint	cero
plasticos	pladministracion_tarjetas	pladministracion_tarjetas_id	bigint	cero
plasticos	plarchivo_carga_detalle_tarjetas	id	bigint	cero
plasticos	plarchivo_carga_detalle_tarjetas_estatus	id	integer	cero
plasticos	plarchivo_carga_stock_tarjetas	id	bigint	cero
plasticos	plarchivo_carga_stock_tarjetas_estatus	id	integer	cero
plasticos	plarchivo_distribucion	id	bigint	cero
plasticos	plarchivo_retorno	id	bigint	cero
plasticos	plarchivo_retorno_detallado	id	bigint	cero
public	acceso_resp_funciones	id_acceso_resp_funciones	integer	extrajudicial
public	acceso_responsabilidades	acceso_responsabilidades_id	integer	extrajudicial
public	accesos	acceso_id	integer	extrajudicial
public	acceso_usuarios	id	integer	extrajudicial
public	accionistas	accionista_id	integer	extrajudicial
public	accionistas_parientes	accionistas_parientes_id	integer	extrajudicial
public	accionistas_trab_ant	accionistas_trab_ant_id	integer	extrajudicial
public	acta_adva	acta_adva_id	integer	extrajudicial
public	actividades	actividad_id	integer	extrajudicial
public	activos	activo_id	integer	extrajudicial
public	activos_asignadoa	id_asignadoa	numeric	extrajudicial
public	activos_auto	id	character varying	extrajudicial
public	activos_bajaactivos	id_bajaactivos	numeric	extrajudicial
public	activos_cat_computo	id	numeric	extrajudicial
public	activos_cat_mobiliarioyequipo	id	numeric	extrajudicial
public	activos_cat_motivos	id	character varying	extrajudicial
public	activos_cat_telecomunicaciones	id	numeric	extrajudicial
public	activos_cat_tipo	id_cat_tipo	numeric	extrajudicial
public	activos_cat_transporte	id	numeric	extrajudicial
public	activos_computo	id	numeric	extrajudicial
public	activos_folio_asp	id	integer	extrajudicial
public	activos_folio_opciones	id	integer	extrajudicial
public	activos_mantenimiento	activos_mantenimiento_id	integer	extrajudicial
public	activos_mobiliarioyequipo	id	numeric	extrajudicial
public	activos_solicitudes_inventario	activo_solicitud_inventario_id	integer	extrajudicial
public	activos_telecomunicaciones	id	numeric	extrajudicial
public	activos_transporte	id	numeric	extrajudicial
public	activos_traslado	activos_traslado_id	integer	extrajudicial
public	acumulado_deposito_ahorro	acumulado_deposito_ahorro_id	bigint	extrajudicial
public	acumulado_pago_credito	acumulado_pago_credito_id	bigint	extrajudicial
public	acumulado_retiro_ahorro	acumulado_retiro_ahorro_id	bigint	extrajudicial
public	adm_ejecutable	ejecutable_id	numeric	extrajudicial
public	agente	clave	character varying	extrajudicial
public	agente_admin	clave	character varying	extrajudicial
public	agente_new	clave	character varying	extrajudicial
public	agente_proveedores	agente_proveedores_id	integer	extrajudicial
public	tipos_ahorro	tipo_ahorro_id	integer	extrajudicial
public	tipos_aportaciones	tipo_aportacion_id	integer	extrajudicial
public	tipos_asoc	id	integer	extrajudicial
public	tipos_cargo	id	integer	extrajudicial
public	tipos_clientes	id	integer	extrajudicial
plasticos	plestados	id	integer	cero
public	ahorro_asociados	ahorro_asociados_id	integer	extrajudicial
public	ahorro_auditoria_asimilable	id	integer	extrajudicial
public	ahorro_avisos_retiro	aviso_id	integer	extrajudicial
public	ahorro_beneficiarios	ahorro_beneficiarios_id	integer	extrajudicial
public	ahorro_bitacora	ahorro_bitacora_id	integer	extrajudicial
public	ahorro_bitacora_ventanilla	ahorro_bitacora_ventanilla_id	integer	extrajudicial
public	ahorro_bit_autoriza	ahorro_bit_autoriza_id	integer	extrajudicial
public	ahorro_bit_beneficiarios	ahorro_bit_beneficiarios_id	integer	extrajudicial
public	ahorro_capitalizar_rendimientos	id	integer	extrajudicial
public	ahorro_contrato	ahorro_contrato_id	integer	extrajudicial
public	ahorro_contrato_cancelado	ahorro_contrato_cancelado_id	integer	extrajudicial
public	ahorro_contrato_doctos	ahorro_contrato_doctos_id	integer	extrajudicial
public	ahorro_corte	ahorro_corte_id	integer	extrajudicial
public	ahorro_deposito	deposito_id	integer	extrajudicial
public	ahorro_deposito_detalles	ahorro_deposito_detalle_id	integer	extrajudicial
public	ahorro_destinos_tanda	id	integer	extrajudicial
public	ahorro_disposiciones	id	integer	extrajudicial
public	ahorro_doctos_imprimir	ahorro_doctos_imprimir_id	integer	extrajudicial
public	ahorro_edocuenta	ahorro_edocuenta_id	integer	extrajudicial
public	ahorro_garantias	control	character varying	extrajudicial
public	ahorro_garantias_cancelado	ahorro_garantias_cancelado_id	integer	extrajudicial
public	ahorro_garantias_disposiciones	movimiento_id	integer	extrajudicial
public	ahorro_ide_valores	ahorro_ide_valores_id	integer	extrajudicial
public	ahorro_imprime_edocuenta	ahorro_imprime_edocuenta_id	integer	extrajudicial
public	ahorro_imprime_edocuenta_credito	ahorro_imprime_edocuenta_credito_id	integer	extrajudicial
public	ahorro_imprime_edocuenta_detalle	ahorro_imprime_edocuenta_detalle_id	integer	extrajudicial
public	ahorro_isr_asimilable	id	integer	extrajudicial
public	ahorro_isr_valores	ahorro_isr_valores_id	integer	extrajudicial
public	ahorro_lista_doctos	ahorro_lista_doctos_id	integer	extrajudicial
public	ahorro_metas	id	integer	extrajudicial
public	ahorro_metas_detalle	id	integer	extrajudicial
public	ahorro_motivos_no_reinvertir	id	integer	extrajudicial
public	ahorro_movimientos	movimiento_id	smallint	extrajudicial
public	ahorro_no_reinvertir	id	integer	extrajudicial
public	ahorro_pagares	pagare_id	integer	extrajudicial
public	ahorro_pagoscredito	deposito_id	integer	extrajudicial
public	ahorro_rangos_rendimiento	ahorro_rangos_rendimiento_id	integer	extrajudicial
public	ahorro_referencias	id	integer	extrajudicial
public	ahorro_rendimiento	rendimiento_id	integer	extrajudicial
public	ahorro_rendimiento_vigente	rendimiento_vigente_id	integer	extrajudicial
public	ahorro_renovaciones	renovacion_id	integer	extrajudicial
public	ahorro_requisitos	id	bigint	extrajudicial
public	ahorro_requisitos_datos	ahorro_contrato_id	integer	extrajudicial
public	ahorro_retenciones_apertura	ahorro_retenciones_apertura_id	integer	extrajudicial
public	ahorro_retenciones_corte	ahorro_retenciones_corte_id	integer	extrajudicial
public	ahorro_saldos	ahorro_saldos_id	integer	extrajudicial
public	ahorro_tipo_auditoria	clave	character varying	extrajudicial
public	ahorro_transferencias	id	integer	extrajudicial
public	almacen	almacen_id	integer	extrajudicial
public	almacen_inventario	almacen_inventario_id	integer	extrajudicial
public	analisis_calificaciones	analisis_calificacion_id	integer	extrajudicial
public	analisis_informativo_nogaleros	id_solicitud	bigint	extrajudicial
public	analisis_modulos	analisis_modulos_id	smallint	extrajudicial
public	anexo_balance_columnas	anexo_id	integer	extrajudicial
public	anexo_balance_ctasdet	anexo_id	integer	extrajudicial
public	anexo_balance_ctasorden	anexo_id	integer	extrajudicial
public	anexo_balance_ctassal	anexo_balance_ctassal_id	integer	extrajudicial
public	anexo_balance_detalle	anexo_det	integer	extrajudicial
public	anexo_balance_saldos	anexo_balance_saldos_id	integer	extrajudicial
public	anexo_cambios_columnas	anexo_id	integer	extrajudicial
public	anexo_cambios_detalle	anexo_det	integer	extrajudicial
public	anexo_cambios_saldos	anexo_cambios_saldos_id	integer	extrajudicial
public	anexo_estado_columnas	anexo_id	integer	extrajudicial
public	anexo_estado_detalle	anexo_det	integer	extrajudicial
public	anexo_estado_saldos	anexo_estado_saldos_id	integer	extrajudicial
public	anexo_r03c0331	anexo_id	integer	extrajudicial
public	anexo_r03c0331_detalle	anexo_det_id	integer	extrajudicial
public	anexo_r03c0331_saldos	anexo_r03c0331_saldos_id	integer	extrajudicial
public	anexo_r08a0811	anexo_id	integer	extrajudicial
public	anexo_r08a0811_detalle	anexo_det_id	integer	extrajudicial
public	anexo_r08a0811_saldos	anexo_r08a0811_saldos_id	integer	extrajudicial
public	anexo_r08a0815	anexo_id	integer	extrajudicial
public	anexo_r08a0815_detalle	anexo_det_id	integer	extrajudicial
public	anexo_r08a0815_saldos	anexo_r08a0815_saldos_id	integer	extrajudicial
public	anexo_r08a0815_vencimientos	anexo_r08a0815_vencimientos_id	integer	extrajudicial
public	anexo_r09c0922	anexo_id	integer	extrajudicial
public	anexo_r09c0922_detalle	anexo_det_id	integer	extrajudicial
public	anexo_r09c0922_saldos	anexo_r09c0922_saldos_id	integer	extrajudicial
public	anexo_r20a2011	anexo_id	integer	extrajudicial
public	anexo_r21a211_columnas	anexo_id	integer	extrajudicial
public	anexo_r21a211_detalle	anexo_det	integer	extrajudicial
public	anexo_variaciones_columnas	anexo_id	integer	extrajudicial
public	anexo_variaciones_detalle	anexo_det	integer	extrajudicial
public	anexo_variaciones_saldos	anexo_variaciones_saldos_id	integer	extrajudicial
public	apartado	control	character varying	extrajudicial
public	aplicaciones	aplicacion_id	integer	extrajudicial
public	aplicacion_visita	id	integer	extrajudicial
public	aportacion_inicial_sol	aportacion_inicial_sol_id	integer	extrajudicial
public	asignacion_cartera_bitacora	id	integer	extrajudicial
public	asignacion_cheque	asignacion_cheque_id	integer	extrajudicial
public	asignacion_movimiento	asignacion_movimiento_id	integer	extrajudicial
public	asignacion_movimiento_detalles	asignacion_movimiento_detalles_id	integer	extrajudicial
public	auditoria_cobranza	auditoria_cobranza_id	integer	extrajudicial
public	auditoria_evaluaciones_solicitudes	auditoria_evaluaciones_solicitudes_id	integer	extrajudicial
public	auditoria_pagos	auditoria_pagos_id	integer	extrajudicial
public	auditoria_pagos_aportaciones	auditoria_pagos_aportaciones_id	integer	extrajudicial
public	auditoria_solicitudes	auditoria_solicitudes_id	bigint	extrajudicial
public	autorizaciones	autorizaciones_id	integer	extrajudicial
public	autorizaciones_solicitante	autorizaciones_solicitante_id	integer	extrajudicial
public	autoriza_credito	autoriza_credito_id	integer	extrajudicial
public	autorizar_cambio_sucursal	id	integer	extrajudicial
public	aval	control	character varying	extrajudicial
public	avales	aval_id	bigint	extrajudicial
public	ayr_basilea	id	integer	extrajudicial
public	ayr_califro	id	integer	extrajudicial
public	ayr_eventos	id	integer	extrajudicial
public	ayr_eventos_basilea	id	integer	extrajudicial
public	ayr_lineas_negocios	id	integer	extrajudicial
public	ayr_niveles_impactos	id	integer	extrajudicial
public	ayr_ocurrencias	id	integer	extrajudicial
public	ayr_procesos	id	integer	extrajudicial
public	ayr_subprocesos	id	integer	extrajudicial
public	ayr_tipos_eventos	id	integer	extrajudicial
public	ayr_tipos_impactos	id	integer	extrajudicial
public	balance_general_columnas	columna_id	integer	extrajudicial
public	balance_general_detalle	detalle_id	integer	extrajudicial
public	bancos_conciliacion	bancos_conciliacion_id	integer	extrajudicial
public	bancos_conciliacion_ref	bancos_conciliacion_ref_id	integer	extrajudicial
public	bancos_tabulador_comisiones	id	integer	extrajudicial
public	beneficiarios_seguro	beneficiarios_seguro_id	integer	extrajudicial
public	bitacora	sec	bigint	extrajudicial
public	bitacora_cuentas	bitacora_cuentas_id	integer	extrajudicial
public	bitacora_doctos	bitacora_docto_id	integer	extrajudicial
public	bitacora_programacion_calculo	bitacora_programacion_calculo_id	integer	extrajudicial
public	bit_autoriza	bit_autoriza_id	integer	extrajudicial
public	bit_poliza	sec	integer	extrajudicial
public	bit_prov	sec	bigint	extrajudicial
public	bit_rechum	bit_rechum_id	integer	extrajudicial
public	boveda_tipo_operacion	id	integer	extrajudicial
public	buro_bitacora	buro_id	integer	extrajudicial
public	buro_calificaciones	buro_calificaciones_id	integer	extrajudicial
public	buro_corte	buro_corte_id	integer	extrajudicial
public	buro_datos_detalle	control	character varying	extrajudicial
public	buro_desactualizadas_errores	id	integer	extrajudicial
public	buro_desactualizadas_recibidas	id	integer	extrajudicial
public	buro_desactualizadas_recibidas_morales	id	integer	extrajudicial
public	buro_desactualizadas_respuesta	id	integer	extrajudicial
public	buro_empleos	buro_empleo_id	integer	extrajudicial
public	buro_errores	buro_errores_id	integer	extrajudicial
public	buro_escribe	buro_escribe_id	integer	extrajudicial
public	buro_giros	clave_giro	character varying	extrajudicial
public	buro_moral_corte	buro_id	integer	extrajudicial
public	buro_nombres	control	character varying	extrajudicial
public	buro_nombres	id_solicitante	character varying	extrajudicial
public	buro_saldos	buro_saldos_id	integer	extrajudicial
public	buro_tipo_contrato	buro_tipo_contrato_id	integer	extrajudicial
public	cadenas_inversion	cadena_id	integer	extrajudicial
public	cajas	caja_id	smallint	extrajudicial
public	cajas_usuarios	cajas_usuarios_id	integer	extrajudicial
public	calculos_comisiones	calculos_comisiones_id	integer	extrajudicial
public	calculos_comisiones_det	calculos_comisiones_det_id	integer	extrajudicial
public	calculos_comisiones_fact_repago_advo_det	id	integer	extrajudicial
public	calculos_comisiones_fact_repago_det	id	integer	extrajudicial
public	calculos_comisiones_plan_recuperacion	id	integer	extrajudicial
public	calculos_comisiones_promedio	calculos_comisiones_promedio_id	integer	extrajudicial
public	calculos_comisiones_region	calculos_comisiones_region_id	integer	extrajudicial
public	calculos_metas_colocacion_vencida_det	calculos_metas_colocacion_vencida_det_id	integer	extrajudicial
public	calc_v_tmprangovencido_corte_0	calc_v_tmprangovencido_corte_0_id	integer	extrajudicial
public	calc_v_tmprangovencido_corte_extra	calc_v_tmprangovencido_corte_0_id	integer	extrajudicial
public	calendario_rees	num_calendario_s	bigint	extrajudicial
public	calificacion_analisis_cuantitativo	cal_ana_cuan_id	integer	extrajudicial
public	centenas	num	smallint	extrajudicial
public	calificacion_creditos_productos	calificacion_credito_producto_id	bigint	extrajudicial
public	calificacion_experiencia_pago	calificacion_experiencia_pago_id	integer	extrajudicial
public	calificacion_individual_nivelriesgo	calificacion_individual_nivelriesgo_id	integer	extrajudicial
public	calificacion_nivelriesgo	calificacion_id	integer	extrajudicial
public	calificacion_productos	calificacion_id	integer	extrajudicial
public	calificacion_riesgo_finan	calificacion_riesgo_finan_id	integer	extrajudicial
public	calificacion_riesgo_indu	calificacion_riesgo_indu_id	integer	extrajudicial
public	campos_tabla	campos_tabla_id	integer	extrajudicial
public	campos_validar	campos_validar_id	integer	extrajudicial
public	campos_validar_detalle	campos_validar_detalles_id	integer	extrajudicial
public	capital_neto_columnas	columna_id	integer	extrajudicial
public	capital_neto_detalle	detalle_id	integer	extrajudicial
public	carreras	id	numeric	extrajudicial
public	cartera	cartera_id	integer	extrajudicial
public	cartera_moras	cartera_mora_id	integer	extrajudicial
public	cartera_moras_det	cartera_mora_det_seq	integer	extrajudicial
public	cartera_vencida_oficial	id	integer	extrajudicial
public	cartera_vencida_oficial_historico	id	integer	extrajudicial
public	cartera_vencida_oficial_plan_regula_recupera	id	integer	extrajudicial
public	carteraxoficial	id	integer	extrajudicial
public	castigo_venta_cartera_columnas	columna_id	integer	extrajudicial
public	cat_actividades_pronafim	clave	integer	extrajudicial
public	cat_agen	cmpioagenc	smallint	extrajudicial
public	catalogoestado	id_estado	numeric	extrajudicial
public	cat_analisis_riesgo	analisis_id	smallint	extrajudicial
public	cat_area_evaluar	id_area	smallint	extrajudicial
public	cat_areas	cat_areas_id	integer	extrajudicial
public	cat_aspectos_cualitativos	id	integer	extrajudicial
public	cat_bancos	cat_banco_id	smallint	extrajudicial
public	cat_buckets	id	integer	extrajudicial
public	cat_buckets_empleados	id	integer	extrajudicial
public	cat_ciclo	clave	smallint	extrajudicial
public	cat_codigos_banamex_citidirect	id	integer	extrajudicial
public	cat_comites	cat_comite_id	integer	extrajudicial
public	cat_como_entero	id	smallint	extrajudicial
public	cat_compania_tel	id_cat_compania_tel	integer	extrajudicial
public	cat_comprobantes	cat_comprobante_id	integer	extrajudicial
public	cat_conceptos	id	integer	extrajudicial
public	cat_cred_etiq	id	integer	extrajudicial
public	cat_creditos	clave	smallint	extrajudicial
public	cat_cumplimientos	cat_cumplimiento_id	integer	extrajudicial
public	cat_destinos_finrural	cat_des_finrural_id	integer	extrajudicial
public	cat_destinos_pronafim	destino_credito_id	integer	extrajudicial
public	cat_detalle_scoring	id	smallint	extrajudicial
public	cat_dictamen	clave	smallint	extrajudicial
public	cat_domicilios	cat_domicilio_id	integer	extrajudicial
public	cat_empresas	clave	bigint	extrajudicial
public	cat_estador	estador_id	smallint	extrajudicial
public	cat_estudios	clave	smallint	extrajudicial
public	cat_etapas_gpos	gpo_etapa	integer	extrajudicial
public	cat_examenes	id_examen	smallint	extrajudicial
public	cat_experiencia_pagos	experiencia_pagos_id	integer	extrajudicial
public	cat_fideicomisos	cat_fideicomiso_id	integer	extrajudicial
public	cat_gastos	clave	smallint	extrajudicial
public	cat_giros	id	smallint	extrajudicial
public	catinsti	cinsinstit	smallint	extrajudicial
public	catinsti_formas_pagos	catinsti_formas_pagos_id	integer	extrajudicial
public	cat_lista_doctos	id	smallint	extrajudicial
public	cat_mod_contacto	id	smallint	extrajudicial
public	cat_modulos	id	integer	extrajudicial
public	cat_motivo_baja	cat_motivo_baja_id	smallint	extrajudicial
public	catmpio	cmpiompio	smallint	extrajudicial
public	cat_niveles_perfiles	cat_nivel_perfil_id	integer	extrajudicial
public	cat_nivel_intereses	nivel_interes_id	integer	extrajudicial
public	catofici	coficlave	smallint	extrajudicial
public	cat_operaciones_ci	operaciones_ci_id	integer	extrajudicial
public	cat_operaciones_cnbv	operaciones_cnbv_id	integer	extrajudicial
public	cat_parametro_ven	cat_parametro_ven_id	smallint	extrajudicial
public	cat_participantes	id	bigint	extrajudicial
public	cat_periodos	cat_periodo_id	integer	extrajudicial
public	cat_porc_redis	id	bigint	extrajudicial
public	cat_rango_gastos_cobranza	id	integer	extrajudicial
public	cat_rangos	cat_rangos_id	integer	extrajudicial
public	cat_razon_rechazo	id	smallint	extrajudicial
public	cat_referencias	referencia_id	smallint	extrajudicial
public	cat_relacion	id	integer	extrajudicial
public	cat_relacion_temp	id	integer	extrajudicial
public	cat_reservas	cat_reserva_id	integer	extrajudicial
public	cat_resultado	resultado_id	smallint	extrajudicial
public	cat_resultado_scoring	id	integer	extrajudicial
public	cat_roles_pronafim	rol_en_hogar_id	integer	extrajudicial
public	cat_sectores	cat_secor_id	integer	extrajudicial
public	cat_seguros	seguro_id	integer	extrajudicial
public	cat_situacion_estableci	situacion_esta_id	integer	extrajudicial
public	cat_subproductos	id	integer	extrajudicial
public	cat_supervision	id	integer	extrajudicial
public	cat_telefonos	id_cat_telefono	integer	extrajudicial
public	cat_telefonos_conv	cat_telefenos_conv_id	integer	extrajudicial
public	cat_tipo	id_tipo	smallint	extrajudicial
public	cat_tipo_comprobacion	id	integer	extrajudicial
public	cat_tipocredito	tipocredito_id	smallint	extrajudicial
public	cat_tipos_calculo	cat_tipo_calculo_id	integer	extrajudicial
public	cat_tipos_contratos	cat_tipo_contrato_id	integer	extrajudicial
public	cat_tipos_corte	id	bigint	extrajudicial
public	cat_ubicacion_negocio_pronafim	ubicacion_negocio_id	integer	extrajudicial
public	cat_valores_corte	id	bigint	extrajudicial
public	cat_vivienda	vivienda_id	smallint	extrajudicial
public	cat_zonas	cat_zona_id	smallint	extrajudicial
public	cds_prod_causas	cds_prod_causa_id	smallint	extrajudicial
public	cds_productos	cds_producto_id	smallint	extrajudicial
public	cds_registro	cds_folio	character varying	extrajudicial
public	cedula_eval	control	character varying	extrajudicial
public	cedula_insptel	control	character varying	extrajudicial
public	cedula_insptel_garantias	cedula_insptel_garantias_id	integer	extrajudicial
public	cedulas_compromisos	cedula_compromiso_id	integer	extrajudicial
public	cedulas_compromisos_det	cedula_compromiso_det_id	integer	extrajudicial
public	cheques	cheques_id	integer	extrajudicial
public	cheques_gastos	cheques_gastos_id	bigint	extrajudicial
public	ci_comentarios	ci_comentarios_id	integer	extrajudicial
public	cierre_diario	cierre_diario_id	bigint	extrajudicial
public	cierre_mes	cierre_mes_id	integer	extrajudicial
public	ci_operaciones	operacion_id	integer	extrajudicial
public	circulo_accionistas_avales	circulo_accionistas_avales_id	integer	extrajudicial
public	circulo_bitacora	circulo_id	integer	extrajudicial
public	circulo_califica	circulo_califica_id	integer	extrajudicial
public	circulo_calificaciones	circulo_calificaciones_id	integer	extrajudicial
public	circulo_cat_frec_pagos	valor	character varying	extrajudicial
public	circulo_cat_tipo_resp	valor	character varying	extrajudicial
public	circulo_comercial	circulo_comercial_id	integer	extrajudicial
public	circulo_consultas_auditoria	folio_consulta_circulo	integer	extrajudicial
public	circulo_consultas_efectuadas	circulo_consultas_efectuadas_id	integer	extrajudicial
public	circulo_cuentas	circulo_cuentas_id	integer	extrajudicial
public	circulo_datos_generales	circulo_datos_generales_id	integer	extrajudicial
public	circulo_declarativa	circulo_declarativa_id	integer	extrajudicial
public	circulo_domicilios	circulo_domicilios_id	integer	extrajudicial
public	circulo_empleos	circulo_empleos_id	integer	extrajudicial
public	circulo_envios	circulo_envios_id	integer	extrajudicial
public	circulo_errores	circulo_errores_id	integer	extrajudicial
public	circulo_escribe	circulo_escribe_id	integer	extrajudicial
public	circulo_escribe_errores	circulo_escribe_errores_id	integer	extrajudicial
public	circulo_hawk	circulo_hawk_id	integer	extrajudicial
public	circulo_hawk_hr	circulo_hawk_id	integer	extrajudicial
public	circulo_historia	circulo_historia_id	integer	extrajudicial
public	circulo_pagos	factura_id	integer	extrajudicial
public	circulo_personas	circulo_personas_id	integer	extrajudicial
public	circulo_saldos	circulo_saldos_id	integer	extrajudicial
public	circulo_scoring	id	bigint	extrajudicial
public	clabe_standar	clabe	character varying	extrajudicial
public	clas_gasto	clas_gasto_id	integer	extrajudicial
public	clientes	rfc	character varying	extrajudicial
public	cnbv_auditoria_actividades	actividad_id	integer	extrajudicial
public	cnbv_auditoria_actividades_eventos	actividad_evento_id	integer	extrajudicial
public	cnbv_auditoria_puesto_app	id_auditoria_puestos_cnbv	integer	extrajudicial
public	cnbv_auditoria_puestos	id	integer	extrajudicial
public	cnbv_cartera	cnbv_cartera_id	bigint	extrajudicial
public	cnbv_comentarios	comentarios_cnbv_id	integer	extrajudicial
public	cnbv_operaciones	operacion_id	bigint	extrajudicial
public	cobranza	no_cobranza	integer	extrajudicial
public	cobranza_paso	no_cobranza	integer	extrajudicial
public	cobranza_persona	id	integer	extrajudicial
public	cobro_servicio	sec_cob	bigint	extrajudicial
public	cof_activos_asignado	cof_activos_asignado_id	integer	extrajudicial
public	cof_bitacora_asigna_saldo	cof_bitacora_asigna_saldo_id	numeric	extrajudicial
public	cof_bitacora_caja	id	integer	extrajudicial
public	cof_bitacora_conciliar	id	integer	extrajudicial
public	cof_bitacoras	id	integer	extrajudicial
public	cof_cat_comisiones	id	bigint	extrajudicial
public	cof_categorias_establecimientos	cof_categoria_establecimiento_id	integer	extrajudicial
public	cof_cat_iva_movimiento	id	integer	extrajudicial
public	cof_comisiones_empresas_periodo	id	integer	extrajudicial
public	cof_comisiones_empresas_tabuladores	id	bigint	extrajudicial
public	cof_comisiones_empresas_valores	id	integer	extrajudicial
public	cof_comisiones_historico	cof_comisiones_historico	integer	extrajudicial
public	cof_contrato_paquetes	id_contrato_paquete	integer	extrajudicial
public	cof_contratos	cof_contrato_id	numeric	extrajudicial
public	cof_contratos_auditoria_bloqeo	cof_contratos_auditoria_bloqeo_id	integer	extrajudicial
public	cof_creditos_comisiones	cof_credito_comision_id	integer	extrajudicial
public	cof_cuentas_terceros	cof_cuenta_tercero_id	integer	extrajudicial
public	cof_desde_hasta	id	integer	extrajudicial
public	cof_establecimientos	cof_establecimiento_id	numeric	extrajudicial
public	cof_establecimientos_contrato	cof_establecimiento_contrato_id	numeric	extrajudicial
public	cof_establecimientos_cuentas	cof_establecimiento_cuenta_id	numeric	extrajudicial
public	cof_establecimientos_estatus	cof_establecimientos_estatus	integer	extrajudicial
public	cof_hist_limites_credito	cof_hist_limites_credito_id	numeric	extrajudicial
public	cof_hist_saldos	cof_hist_saldo_id	integer	extrajudicial
public	cof_isr	cof_isr_id	integer	extrajudicial
public	cof_liquidaciones	cof_liquidacion_id	integer	extrajudicial
public	cof_log	id	integer	extrajudicial
public	cof_log_boveda	id	integer	extrajudicial
public	cof_log_recargamax	id	integer	extrajudicial
public	cof_metas	cof_meta_id	integer	extrajudicial
public	cof_metas_detalles	cof_metas_detalles_id	integer	extrajudicial
public	cof_movimiento_autoriza	id	integer	extrajudicial
public	cof_movimientos	cof_movimiento_id	integer	extrajudicial
public	cof_movimientosxaplicar	cof_movimientoxaplicar_id	integer	extrajudicial
public	cof_paquetes_comisiones	id	integer	extrajudicial
public	cof_productos_metas	cof_productos_metas_id	integer	extrajudicial
public	cof_rangos_comision	id	integer	extrajudicial
public	cof_tab_tran_op	id	integer	extrajudicial
public	cof_tab_tran_param	id	integer	extrajudicial
public	cof_tabulador_credito	id	integer	extrajudicial
public	cof_tabulador_paquete	id	integer	extrajudicial
public	cof_tarjetas	cof_tarjeta_id	numeric	extrajudicial
public	cof_testigos_sucursal	cof_testigos_sucursal_id	integer	extrajudicial
public	cof_tran_det_diario	id	integer	extrajudicial
public	cof_tran_det_diario_desglosado	id	integer	extrajudicial
public	cof_transaccion	id	integer	extrajudicial
public	colonia	clave	smallint	extrajudicial
public	colonia_interm	clave	smallint	extrajudicial
public	comisiones_admin_cumplimiento_monto	id	integer	extrajudicial
public	comisiones_admin_cumplimiento_ope	id	integer	extrajudicial
public	comisiones_admin_factor_abcdef	id	integer	extrajudicial
public	comisiones_admin_plan_regula	id	integer	extrajudicial
public	comisiones_admin_renovaciones	id	integer	extrajudicial
public	comisiones_admin_rotacion_rh	id	integer	extrajudicial
public	comisiones_admin_tasa_repago	id	integer	extrajudicial
public	comisiones_bolsa_incentivos	id	integer	extrajudicial
public	comisiones_cartera_monto	id	integer	extrajudicial
public	comisiones_cartera_ope	id	integer	extrajudicial
public	comisiones_categorias_sucursales	id	integer	extrajudicial
public	comisiones_cumplimiento_monto	id	integer	extrajudicial
public	comisiones_cumplimiento_monto_capacitacion	id	integer	extrajudicial
public	comisiones_cumplimiento_ope	id	integer	extrajudicial
public	comisiones_cumplimiento_ope_capacitacion	id	integer	extrajudicial
public	comisiones_factor_abcde	id	integer	extrajudicial
public	comisiones_factor_prepago	id	integer	extrajudicial
public	comisiones_gestores	id	integer	extrajudicial
public	comisiones_gestores_detalles	id	integer	extrajudicial
public	comisiones_gestores_externos	comisiones_gestores_externos_id	bigint	extrajudicial
public	comisiones_gestores_meta	id	integer	extrajudicial
public	comisiones_gestores_porcentajes	id	integer	extrajudicial
public	comisiones_gestores_tabuladores	id	integer	extrajudicial
public	comisiones_plan_regula_recupera	id	integer	extrajudicial
public	comisiones_renovaciones	id	integer	extrajudicial
public	comisiones_sucursales_categorias	id	integer	extrajudicial
public	comisiones_sucursales_plantilla	id	integer	extrajudicial
public	comisiones_sucursales_puestos_incentivos	id	integer	extrajudicial
public	comisiones_sueldos_puestos_categorias	id	integer	extrajudicial
public	comision_param	sec	bigint	extrajudicial
public	comites	comite_id	integer	extrajudicial
public	conceptos	clave	smallint	extrajudicial
public	conceptos_creditos	id	integer	extrajudicial
public	conceptos_creditos_historico	id	integer	extrajudicial
public	conceptos_facturacion	concepto_facturacion_id	integer	extrajudicial
public	conceptos_inversion	concepto_id	integer	extrajudicial
public	conceptos_productos	id	integer	extrajudicial
public	conceptos_solicitantes	id	integer	extrajudicial
public	conceptos_solicitudes	id	integer	extrajudicial
public	conciliaciones	id_deposito	numeric	extrajudicial
public	configuracion_convenio	id	bigint	extrajudicial
public	configuracion_empresa	id	integer	extrajudicial
public	con_grupo_valores	grupo_valor_id	numeric	extrajudicial
public	consultas_circulo	folioconsulta	bigint	extrajudicial
public	consultas_solicitante	id	integer	extrajudicial
public	contable_conciliacion	contable_conciliacion_id	integer	extrajudicial
public	contencion_detalles	id	integer	extrajudicial
public	contencion_etapas	id	integer	extrajudicial
public	contencion_reportes	id	integer	extrajudicial
public	contencion_seguimientos	id	integer	extrajudicial
public	cont_oficial	cont_oficial_id	integer	extrajudicial
public	cont_pro	cont_pro_id	integer	extrajudicial
public	contrato	control	character varying	extrajudicial
public	contrato_admin	control	character varying	extrajudicial
public	contrato_folios_recibo_focir	contrato_folios_recibo_focir_id	integer	extrajudicial
public	contrato_internet	id	integer	extrajudicial
public	contratos	contratos_id	integer	extrajudicial
public	contrato_seguro	no_certificado	integer	extrajudicial
public	contrato_subsidio	contrato_subsidio_id	integer	extrajudicial
public	control_mensaje	control_mensaje_id	integer	extrajudicial
public	con_valores	valor_id	numeric	extrajudicial
public	convenio	id_convenio	integer	extrajudicial
public	convenio_liquidacion	control	character varying	extrajudicial
public	convenio_liquidacion_eliminado	id	bigint	extrajudicial
public	convenio_pagares	id	bigint	extrajudicial
public	convenio_pagares_eliminado	id	bigint	extrajudicial
public	convenios_empresas	id_convenio	bigint	extrajudicial
public	convenios_proveedores	id_convenio	bigint	extrajudicial
public	coordinaciones	coordinacion_id	smallint	extrajudicial
public	corte_transferencias_tratamientos	corte_transferencias_tratamientos_id	integer	extrajudicial
public	cr_bd_buro_omisiones	id	integer	extrajudicial
public	cr_buro_bd_exclusion	id	integer	extrajudicial
public	crconfig_conceptos_conv	id	bigint	extrajudicial
public	crcredito_buro_excepciones	id	integer	extrajudicial
public	cr_creditos_siiof	control_global	character varying	extrajudicial
public	cr_creditos_siiof	control_interno	character varying	extrajudicial
public	credito	control	character varying	extrajudicial
public	credito_eliminado	credito_eliminado_id	integer	extrajudicial
public	credito_reest	id_reest_s	bigint	extrajudicial
public	crhistorico_proc_pagos	id	bigint	extrajudicial
public	cr_previo_convenioliquidacion	id	bigint	extrajudicial
public	cr_previo_conveniopagares	id	bigint	extrajudicial
public	crproc_pagos	id	bigint	extrajudicial
public	crprog_benef	id	bigint	extrajudicial
public	crprogramas_cli_esp	id	bigint	extrajudicial
public	crprogramas_visibles	id	bigint	extrajudicial
public	crtipos_oper	id	integer	extrajudicial
public	ctas_contables	ctas_contables_id	integer	extrajudicial
public	cuentas_cnbv	cuenta_id	character	extrajudicial
public	cuentas_cnbv_mapeo	cuenta_mapeo_id	integer	extrajudicial
public	cuentas_cnbv_saldos	cuentas_cnbv_saldos_id	integer	extrajudicial
public	cuentas_cnbv_tmp	cuentas_cnbv_tmp_id	integer	extrajudicial
public	cuotas	cuotas_id	integer	extrajudicial
public	cuotas_minimas	cuotas_minimas_det_id	integer	extrajudicial
public	cuotas_minimas_det	cuotas_minimas_det_id	integer	extrajudicial
public	cursos	cursos_id	integer	extrajudicial
public	datos_adicionales_credito	id	integer	extrajudicial
public	datos_adicionales_solicitud	id	integer	extrajudicial
public	datos_credito	control	character varying	extrajudicial
public	dec	num	smallint	extrajudicial
public	decenas	num	smallint	extrajudicial
public	denominaciones	denominacion_id	smallint	extrajudicial
public	departamento	departamento_id	integer	extrajudicial
public	departamento_usuarios_autorizados	departamento_usuarios_autorizados_id	integer	extrajudicial
public	dependientes_economicos	id_dependiente	integer	extrajudicial
public	depositos_contrato	depositos_contrato_id	integer	extrajudicial
public	descripcion_calificaciones	id_calificacion	smallint	extrajudicial
public	descrip_reservas	id_descrip_res	integer	extrajudicial
public	descuento	descuento	smallint	extrajudicial
public	descuentos	descuentos_id	integer	extrajudicial
public	desgloce	sec	bigint	extrajudicial
public	destino	clave	smallint	extrajudicial
public	destinos_finrural	des_finrural_id	integer	extrajudicial
public	detalle_circulo_scoring	id	integer	extrajudicial
public	detalle_recargamax	id	integer	extrajudicial
public	detalle_reestructuras	id	bigint	extrajudicial
public	deudores	deudor_id	integer	extrajudicial
public	devolucion_bancos	devolucion_banco_id	integer	extrajudicial
public	dfestivo	dfestivo_id	integer	extrajudicial
public	dias_vencido	dias_vencido_id	integer	extrajudicial
public	dias_vencido_temp	identificador	integer	extrajudicial
public	directorio_telefonico	id_directorio_telefonico	integer	extrajudicial
public	distribucion_puestos	distribucion_puestos_id	integer	extrajudicial
public	division	division_id	integer	extrajudicial
public	doctos_digitalizado	doctos_digitalizado_id	integer	extrajudicial
public	doctos_producto	doctos_producto_id	integer	extrajudicial
public	dual	dual_id	integer	extrajudicial
public	ea2_an_fin	id_solicitud	integer	extrajudicial
public	ea2_crediticio	id_solicitud	integer	extrajudicial
public	ea2_cualit	id_solicitud	integer	extrajudicial
public	ea2_pfinan	id_ea2pfinan	integer	extrajudicial
public	ea_an_fin	id_solicitud	integer	extrajudicial
public	ea_ingresos	id_solicitud	integer	extrajudicial
public	ea_justificacion	id_solicitud	integer	extrajudicial
public	ea_mercado	id_solicitud	integer	extrajudicial
public	ea_pfinan	id_eepfinan	integer	extrajudicial
public	edocivil	clave	character varying	extrajudicial
public	edocuenta_amortizaciones	id	integer	extrajudicial
public	edocuenta_comisiones	id	integer	extrajudicial
public	edocuenta_condusef	id	integer	extrajudicial
public	edocuenta_credito	id	integer	extrajudicial
public	edocuenta_datos	id	integer	extrajudicial
public	edocuenta_pagares	id	integer	extrajudicial
public	edocuenta_pagos	id	integer	extrajudicial
public	edocuenta_pagos_detalles	id	integer	extrajudicial
public	edocuenta_pagos_total	id	integer	extrajudicial
public	edocuenta_resumen	id	integer	extrajudicial
public	edocuenta_total_liquidar	id	integer	extrajudicial
public	edocuenta_total_pagar	id	integer	extrajudicial
public	edocuenta_vencimientos	id	integer	extrajudicial
public	edo_resultados_columnas	columna_id	integer	extrajudicial
public	edo_resultados_detalle	detalle_id	integer	extrajudicial
public	ee_comp_vent	id_solicitud	integer	extrajudicial
public	ee_negocio	id_solicitud	integer	extrajudicial
public	empleado	num_empleado	integer	extrajudicial
public	empleado_agente	empleado_agente_id	integer	extrajudicial
public	empleado_parientes	empleado_parientes_id	integer	extrajudicial
public	empleado_puestos_categoria	id	integer	extrajudicial
public	empleado_sueldos	empleado_sueldo_id	integer	extrajudicial
public	empresa_cuentas	id	integer	extrajudicial
public	empresa_depositos	empresa_deposito_id	bigint	extrajudicial
public	empresa_generacion	empresa_generacion_id	bigint	extrajudicial
public	empresas	empresas_id	integer	extrajudicial
public	entrada_salida	entrada_salida_id	integer	extrajudicial
public	errores	errores_id	integer	extrajudicial
public	esquemas	esquema_id	smallint	extrajudicial
public	esquemas_garantias	esquemas_garantias_id	integer	extrajudicial
public	estado	estado_id	integer	extrajudicial
public	estatal	clave	smallint	extrajudicial
public	estatus_deposito	id	integer	extrajudicial
public	estimulo	clave	character varying	extrajudicial
public	estratos	estratos_id	integer	extrajudicial
public	etapas_botones	id_boton	bigint	extrajudicial
public	etapas_procesales	etapas_procesales_id	integer	extrajudicial
public	etapas_seguimiento	etapa_id	integer	extrajudicial
public	evaluacion_analisis_riesgo	solicitud_id	bigint	extrajudicial
public	evaluacion_balancegeneral	balancegeneral_id	bigint	extrajudicial
public	evaluacion_conceptos	evaluacion_concepto_id	integer	extrajudicial
public	evaluacion_edoresultados	edoresultado_id	bigint	extrajudicial
public	evaluacion_edoresultados_variables	evaluacion_edoresultados_variables_id	integer	extrajudicial
public	evaluacion_nivelriesgo	evaluacion_nivelriesgo_id	integer	extrajudicial
public	evaluacion_pagares	sec	bigint	extrajudicial
public	evaluacion_parametros	evaluacion_parametro_id	integer	extrajudicial
public	evaluacion_ponderaciones	ponderacion_id	integer	extrajudicial
public	evaluacion_ponderaciones_det	ponderacion_det_id	integer	extrajudicial
public	evaluacion_realizada	evaluacion_realizada_id	integer	extrajudicial
public	evaluacion_recursos_credito	recurso_id	integer	extrajudicial
public	evaluacion_recursos_solicitante	recurso_id	integer	extrajudicial
public	evaluacion_solicitudes	evaluacion_solicitud_id	integer	extrajudicial
public	evaluacion_variables	evaluacion_variables_id	integer	extrajudicial
public	examen_asignado	fecha_asignacion	date	extrajudicial
public	examen_asignado	num_empleado	integer	extrajudicial
public	examen_asignado	usuario_id	smallint	extrajudicial
public	examen_asignado	id_examen	smallint	extrajudicial
public	examen_realizado	examen_realizado_id	bigint	extrajudicial
public	examen_realizado_checkbox	examen_realizado_checkbox_id	integer	extrajudicial
public	expediente	expediente_id	integer	extrajudicial
public	expediente_digital	num_empleado	integer	extrajudicial
public	factura	folio	character varying	extrajudicial
public	facturas	factura_id	integer	extrajudicial
public	facturas_detalles	factura_detalle_id	integer	extrajudicial
public	factura_telefonia	factura_telefonia_id	integer	extrajudicial
public	factura_telefonia_detalles	factura_telefonia_detalles_id	integer	extrajudicial
public	fallido	fallido_id	integer	extrajudicial
public	fases	fase_id	integer	extrajudicial
public	fases_usuarios	fase_usuarios_id	integer	extrajudicial
public	fases_usuarios_autorizaciones	fase_id	integer	extrajudicial
public	fid_asociados	asociado_id	integer	extrajudicial
public	fid_bitacoras	bitacora_id	integer	extrajudicial
public	fid_bit_autoriza	bit_autoriza_id	integer	extrajudicial
public	fid_bit_beneficiarios	bit_beneficiario_id	integer	extrajudicial
public	fid_contratos	contrato_id	integer	extrajudicial
public	fid_cortes	corte_id	integer	extrajudicial
public	fid_costos_admon	costo_admon_id	integer	extrajudicial
public	fid_depositos_fideicomisos	deposito_id	integer	extrajudicial
public	fid_desc_movimientos	desc_movimiento_id	integer	extrajudicial
public	fid_edoscuenta	edocuenta_id	integer	extrajudicial
public	fideicomisos	control	character varying	extrajudicial
public	fid_lista_doctos	lista_docto_id	integer	extrajudicial
public	fid_movimientos	movimiento_id	integer	extrajudicial
public	fid_rangos_rendimiento	rango_rendimiento_id	integer	extrajudicial
public	fid_rendimientos	rendimiento_id	integer	extrajudicial
public	fid_rendimientos_contratos	rendimiento_contrato_id	integer	extrajudicial
public	fid_rendimientos_tasa	rendimiento_tasa_id	integer	extrajudicial
public	fid_retenciones_apertura	retencion_apertura_id	integer	extrajudicial
public	fid_retenciones_apertura_contrato	retencion_apertura_contrato_id	integer	extrajudicial
public	fid_retenciones_corte	retencion_corte_id	integer	extrajudicial
public	fid_retenciones_corte_contrato	retencion_corte_contrato_id	integer	extrajudicial
public	fid_saldos	saldo_id	integer	extrajudicial
public	fid_solicitudes_aplicaciones	solicitud_aplicacion_id	integer	extrajudicial
public	fid_solicitudes_aplicaciones_detalles	solicitud_aplicacion_detalle_id	bigint	extrajudicial
public	fid_temporal	id	integer	extrajudicial
public	fid_tipos_auditoria	tipo_auditoria_id	integer	extrajudicial
public	fid_tipos_movimientos	tipo_movimiento_id	integer	extrajudicial
public	finiquito_cancelado	finiquito_cancelado_id	integer	extrajudicial
public	finiquito_fdo_reserva	id	integer	extrajudicial
public	firmas_cedula_dictaminacion	firmas_cedula_dictaminacion_id	integer	extrajudicial
public	folios_poliza_reservados	id	integer	extrajudicial
public	formas_pagos	forma_pago_id	integer	extrajudicial
public	formas_supervision	id	integer	extrajudicial
public	formas_supervision_detalle	id	integer	extrajudicial
public	form_seguimiento	form_seguimiento_id	integer	extrajudicial
public	fuente_activa	fuente_activa_id	integer	extrajudicial
public	fuentes	clave	character varying	extrajudicial
public	fuentes_division	fuentes_division_id	smallint	extrajudicial
public	funciones	funcion_id	integer	extrajudicial
public	garante	control	character varying	extrajudicial
public	garantesc	garante_id	smallint	extrajudicial
public	garantias	control	character varying	extrajudicial
public	garantias_paso	control	character varying	extrajudicial
public	gastos_impuesto	gastos_impuesto_id	numeric	extrajudicial
public	generales	clave	character varying	extrajudicial
public	generales_aportaciones	generales_aportaciones_id	integer	extrajudicial
public	generales_gastos	generales_gastos_id	integer	extrajudicial
public	generales_productos	generales_productos_id	integer	extrajudicial
public	generales_r	clave	character varying	extrajudicial
public	generales_resp	clave	character varying	extrajudicial
public	giros	clave	smallint	extrajudicial
public	giros_finrural	giros_finrural_id	integer	extrajudicial
public	grado_prelacion	id	integer	extrajudicial
public	grupo_reportes	grupo_reporte_id	integer	extrajudicial
public	grupo_reportes_det	grupo_reportes_det_id	integer	extrajudicial
public	grupo_riesgo	id	integer	extrajudicial
public	grupo_riesgo_detalle	id	integer	extrajudicial
public	grupos	numero	character varying	extrajudicial
public	grupos_detalles	grupo_detalle_id	bigint	extrajudicial
public	grupos_integrantes	grupo_integrante_id	bigint	extrajudicial
public	herramientas_cobranza	id	integer	extrajudicial
public	hijos	hijos_id	integer	extrajudicial
public	historico_aportacion_inicial	historico_aportacion_inicial_id	integer	extrajudicial
public	historico_comites	historico_comite_id	integer	extrajudicial
public	historico_domicilios	historico_domicilios_id	integer	extrajudicial
public	importacion	importacion_s	bigint	extrajudicial
public	importacion_correos	importacion_correo_id	bigint	extrajudicial
public	importacion_pagos	sec	bigint	extrajudicial
public	importacion_pagos_cargos	importacion_pagos_cargos_id	integer	extrajudicial
public	importacion_pagos_detalle	sec	bigint	extrajudicial
public	importacion_pagos_ref	importacion_pagos_ref_id	integer	extrajudicial
public	impuestos	impuesto_id	integer	extrajudicial
public	impuestos_det	impuesto_det_id	integer	extrajudicial
public	incentivos_colectivos	incentivo_colectivo_id	integer	extrajudicial
public	incentivos_colectivos_det	inc_colectivo_det_id	integer	extrajudicial
public	incidencias	incidencias_id	integer	extrajudicial
public	indicadores	indicador_id	integer	extrajudicial
public	ing_gto_solicitud	sec	integer	extrajudicial
public	insti_saldos	fecha	date	extrajudicial
public	insti_saldos	cinsinstit	smallint	extrajudicial
public	integracion_amortizacion	integracion_amortizacion_id	integer	extrajudicial
public	integracion_credito	integracion_credito_id	integer	extrajudicial
public	integrantes_comites	integrante_comite_id	integer	extrajudicial
public	interes	anio	smallint	extrajudicial
public	interes	tasa	smallint	extrajudicial
public	iso8583_log	id	integer	extrajudicial
public	jucios_embargos	jucio_embargo_id	integer	extrajudicial
public	juicios	juicio_id	bigint	extrajudicial
public	juicios_cuatrimestre	juicios_cuatrimestre_id	bigint	extrajudicial
public	juicios_seguimientos	juicio_seguimiento_id	bigint	extrajudicial
public	juicios_solicitantes	juicio_solicitante_id	bigint	extrajudicial
public	juzgado	id	integer	extrajudicial
public	lavado_archivos	id	integer	extrajudicial
public	lavado_datos	id	integer	extrajudicial
public	lavado_reglas	id	integer	extrajudicial
public	lavado_reglas_detalle	id	integer	extrajudicial
public	layout	layout_id	numeric	extrajudicial
public	layout_estructura	layout_estructura_id	numeric	extrajudicial
public	layout_procesos	layout_proceso_id	numeric	extrajudicial
public	layout_procesos_cargas	layout_proceso_id	numeric	extrajudicial
public	layout_procesos_cargas	no_linea	numeric	extrajudicial
public	liberar_producto	liberar_producto_id	integer	extrajudicial
public	linea_cr	linea_cred	character varying	extrajudicial
public	liq_garhip	id	bigint	extrajudicial
public	lista_doctos	lista_doctos_id	integer	extrajudicial
public	lista_doctos_solicitud	lista_doctos_solicitud_id	integer	extrajudicial
public	localidades	clave	bigint	extrajudicial
public	lote	lote_id	integer	extrajudicial
public	marca	marca_id	integer	extrajudicial
public	mensaje_celular_historico	mensaje_celular_historico_id	integer	extrajudicial
public	mensajes	mensaje_id	integer	extrajudicial
public	mensajes_mule	mensaje_id	integer	extrajudicial
public	menu_funciones	menu_funciones_id	integer	extrajudicial
public	menus	menu_id	smallint	extrajudicial
public	ministra	ministra_id	integer	extrajudicial
public	minuta_contencion	minuta_contencion_id	integer	extrajudicial
public	minuta_funcionarios	minuta_mora_funcionario_id	integer	extrajudicial
public	minuta_gestores_recuperacion	minuta_gestores_recuperacion_id	integer	extrajudicial
public	minuta_mora	minuta_mora_id	integer	extrajudicial
public	minuta_mora_pagares	id	integer	extrajudicial
public	minuta_pagos	minuta_pagos_id	integer	extrajudicial
public	minuta_pagos_contrato	minuta_pagos_contrato_id	integer	extrajudicial
public	moneda	clave	smallint	extrajudicial
public	monedas_valores	moneda_valor_id	bigint	extrajudicial
public	motivo_cambio_nip	id	integer	extrajudicial
public	motivo_reasignacion	motivo_reasignacion_id	integer	extrajudicial
public	movimientos_aportaciones	movimientos_aportaciones_id	integer	extrajudicial
public	movimientos_aportaciones_pend	movimientos_aportaciones_pend_id	integer	extrajudicial
public	movimientos_caja	movimiento_id	integer	extrajudicial
plasticos	plestatus_pan	id	integer	cero
public	movimientos_caja_det	movimientos_caja_det_id	integer	extrajudicial
public	mto_seguimiento	id_mto	smallint	extrajudicial
public	nacionalidades	clave	smallint	extrajudicial
public	obligaciones	obligacion_id	integer	extrajudicial
public	obligaciones_actividades	obligacion_actividad_id	integer	extrajudicial
public	obligaciones_cliente_act	obligacion_cliente_act_id	integer	extrajudicial
public	obligaciones_clientes	obligacion_cliente_id	integer	extrajudicial
public	ocupaciones	clave	smallint	extrajudicial
public	ofertas	id_oferta	numeric	extrajudicial
public	oficiales_colonias	sec	bigint	extrajudicial
public	ofi_cred	numero	smallint	extrajudicial
public	operaciones_vigentes	operaciones_vigente_id	integer	extrajudicial
public	operaciones_vigentes_det	oper_vigente_det_id	integer	extrajudicial
public	pagares	no_pagares	integer	extrajudicial
public	pagares_calc	no_pagares	integer	extrajudicial
public	pagares_reest	pagares_reest_id	integer	extrajudicial
public	pago_comision	id	integer	extrajudicial
public	pago_gpo	pago_gpo_id	integer	extrajudicial
public	pagos	sec	bigint	extrajudicial
public	pagos_aportaciones	pagos_aportaciones_id	integer	extrajudicial
public	pagos_aportaciones_pend_apl	pagos_aportaciones_pend_apl_id	integer	extrajudicial
public	pagos_banco	pagos_banco_id	integer	extrajudicial
public	pagos_calc	sec	bigint	extrajudicial
public	pagos_dacion	pagos_dacion_id	integer	extrajudicial
public	pagos_domiciliados	pago_domiciliado_id	integer	extrajudicial
public	pagos_domiciliados_codigos	pago_domiciliado_codigo_id	integer	extrajudicial
public	pagos_garantia_dacion	pagos_garantia_dacion_id	integer	extrajudicial
public	pagos_gastos	pagos_gastos_id	bigint	extrajudicial
public	pagos_gastos_det	pagos_gastos_det_id	bigint	extrajudicial
public	pagos_gastos_det_impuestos	pagos_gastos_det_impuestos_id	bigint	extrajudicial
public	pagos_gastos_det_prog	pagos_gastos_det_prog_id	bigint	extrajudicial
public	pagos_pend_apl	sec	bigint	extrajudicial
public	pagos_reest	pagos_reest_id	integer	extrajudicial
public	paquetes	id_paquete	character varying	extrajudicial
public	parametros_generales	id	bigint	extrajudicial
public	participantes	participantes_id	integer	extrajudicial
public	participantes_empleos	participante_empleo_id	integer	extrajudicial
public	participantes_empleos_detalles	participante_empleo_detalle_id	integer	extrajudicial
public	pasivo_fondeo_columnas	columna_id	integer	extrajudicial
public	pasivo_fondeo_detalle	detalle_id	integer	extrajudicial
public	pass_ant	pass_ant_id	integer	extrajudicial
public	pena_conv_productos	pena_conv_productos_id	integer	extrajudicial
public	pep	id	integer	extrajudicial
public	perfiles	id_perfil	integer	extrajudicial
public	perfiles_accesos	perfil_acceso_id	integer	extrajudicial
public	perfiles_accesos_detalle	perfil_acceso_detalle_id	integer	extrajudicial
public	perfiles_aplicaciones	perfiles_aplicaciones_id	integer	extrajudicial
public	perfiles_autoriza_solicitud	perfiles_autoriza_solicitud_id	integer	extrajudicial
public	perfiles_campos	id	integer	extrajudicial
public	perfiles_gastos	perfil_id	integer	extrajudicial
public	perfiles_productos	id	integer	extrajudicial
public	perfiles_responsabilidades	id_perfil	integer	extrajudicial
public	perfiles_valores	perfiles_valores_id	integer	extrajudicial
public	periodicidad	dias	smallint	extrajudicial
public	periodo_amort_continuas	id	integer	extrajudicial
public	permisos	permisos_id	integer	extrajudicial
public	peticion	id	integer	extrajudicial
public	planes_recuperacion_cartera	planes_recuperacion_cartera_id	bigint	extrajudicial
public	plazo_subsidio	plazo_subsidio_id	integer	extrajudicial
public	polizac	folio	integer	extrajudicial
public	polizac2	folio	integer	extrajudicial
public	polizas_detalles	poliza_detalle_id	numeric	extrajudicial
public	polizas_interfaces	poliza_interfaz_id	numeric	extrajudicial
public	porcentaje	porcentaje_id	integer	extrajudicial
public	porcentaje_comi	porcentaje_comi_id	integer	extrajudicial
public	praval_referencias	aval_referencias_id	integer	extrajudicial
public	prcat_tipocred	id	bigint	extrajudicial
public	preguntas	id_pregunta	smallint	extrajudicial
public	preguntas_aspectos_cualitativos	id_pregunta	integer	extrajudicial
public	prestamo_detalle	prestamo_detalle_id	integer	extrajudicial
public	prestamo_emp	folio_p	integer	extrajudicial
public	prestamos	prestamos_id	integer	extrajudicial
public	proceso	numero	smallint	extrajudicial
public	produc_ciclos_nogaleros	id_produccion	integer	extrajudicial
public	producto	producto_id	integer	extrajudicial
public	producto_inventario	producto_inventario_id	integer	extrajudicial
public	producto_precio_historico	producto_precio_historico	integer	extrajudicial
public	productos_comision	sec	bigint	extrajudicial
public	productos_metas_cartera	id	integer	extrajudicial
public	prog_clientes_obligaciones	prog_cliente_obligacion_id	integer	extrajudicial
public	prog_metas	prog_meta_id	integer	extrajudicial
public	prog_metas_anuales	region_id	numeric	extrajudicial
public	prog_metas_anuales	producto_id	numeric	extrajudicial
public	prog_metas_anuales	anio	numeric	extrajudicial
public	prog_metas_detalle	prog_meta_det_id	integer	extrajudicial
public	prog_ministraciones	prog_ministra_id	integer	extrajudicial
public	prog_ministra_detalle	prog_ministra_det_id	integer	extrajudicial
public	prog_ministra_detalle_casos	prog_ministra_detalle_casos_id	integer	extrajudicial
public	prog_ministra_detalle_contrato	prog_ministra_detalle_contrato_id	integer	extrajudicial
public	prog_pagos	prog_pago_id	bigint	extrajudicial
public	prog_pagos_detalle	prog_pago_det_id	bigint	extrajudicial
public	programacion_calculo	programacion_calculo_id	integer	extrajudicial
public	programa_porc_quita	id	bigint	extrajudicial
public	programas	id_programa	integer	extrajudicial
public	programa_solicitante	id_programa_solicitante	integer	extrajudicial
public	programa_solicitud	id_programa_solicitud	integer	extrajudicial
public	promotores_colonias	sec	bigint	extrajudicial
public	prorroga_division	prorroga_division_id	integer	extrajudicial
public	prorroga_global	prorroga_global_id	integer	extrajudicial
public	prospecto_renovacion	prospecto_renovacion_id	integer	extrajudicial
public	prospectos	prospectos_id	integer	extrajudicial
public	proveedor	proveedor_id	integer	extrajudicial
public	proveedores	proveedor_id	integer	extrajudicial
public	prov_tipos_gastos	prov_tipos_gastos_id	integer	extrajudicial
public	proy_cuota	proy_cuota_id	integer	extrajudicial
public	prtipoconsultas	id	bigint	extrajudicial
public	pucat_beneficios	id	bigint	extrajudicial
public	puestos	id	character	extrajudicial
public	puestos_categorias	id	integer	extrajudicial
public	ramas_inversion	rama_id	integer	extrajudicial
public	rango_cartera_vencidas_producto	sec	bigint	extrajudicial
public	rangos_ingresos	rango_ingreso_id	integer	extrajudicial
public	rangos_seguimiento	id	integer	extrajudicial
public	reactivos	reactivo_id	smallint	extrajudicial
public	recibo_garantias	recibo_garantias_id	integer	extrajudicial
public	recibos	id_recibo	numeric	extrajudicial
public	recibos_folio_ofi	recibo_folio_ofi_id	integer	extrajudicial
public	recibos_folios_matriz	recibo_folio_matriz_id	integer	extrajudicial
public	recibos_folio_suc	recibo_folio_suc_id	integer	extrajudicial
public	recibos_nominas	recibo_nomina_id	numeric	extrajudicial
public	recibos_res	id_recibo	numeric	extrajudicial
public	reestructuracion	id_reest_s	bigint	extrajudicial
public	reestructuracion_autorizaciones	reestructuracion_autorizacion_id	integer	extrajudicial
public	reestructuracion_canceladas	id_reest_s	bigint	extrajudicial
public	referencia_banco	referencia_banco_id	integer	extrajudicial
public	referencias	id_referencia	integer	extrajudicial
public	referencias_accionistas	referencias_accionista_id	integer	extrajudicial
public	referencias_empleado	referencias_empleado_id	integer	extrajudicial
public	regiones	clave	smallint	extrajudicial
public	regiones_fuentes	regiones_fuentes_id	integer	extrajudicial
public	regiones_une	id	integer	extrajudicial
public	region_telefonia	region_telefonia_id	integer	extrajudicial
public	region_telefonia_estados	region_telefonia_estados_id	integer	extrajudicial
public	registro_prestamo	registro_prestamo_id	integer	extrajudicial
public	relacion_cuentas	relacion_cuentas_id	integer	extrajudicial
public	reportes	reportes_id	integer	extrajudicial
public	reportes_auditoria	peticion_no	bigint	extrajudicial
public	reportes_auditoria_param	reportes_auditoria_param_id	integer	extrajudicial
public	reportes_cartera	id	integer	extrajudicial
public	reportes_fira_periodo	id	integer	extrajudicial
public	representantes	representantes_id	integer	extrajudicial
public	requisitos_producto_inmediato	requisitos_producto_inmediato_id	integer	extrajudicial
public	requisitos_productos	sec	bigint	extrajudicial
public	requisitos_solicitud_credito	requisitos_solicitud_credito_id	integer	extrajudicial
public	rescate_clientes_especiales	control	character varying	extrajudicial
public	rescate_clientes_especiales	id_programa	bigint	extrajudicial
public	rescate_clientes_especiales	solicitante_id	character varying	extrajudicial
public	rescate_clientes_especiales_exp	id	integer	extrajudicial
public	responsabilidades	responsabilidad_id	integer	extrajudicial
public	responsabilidades_autoriza_solicitud	responsabilidades_autoriza_solicitud_id	integer	extrajudicial
public	responsabilidad_funciones	responsabilidad_funciones_id	integer	extrajudicial
public	respuestas_aspectos_cualitativos	respuestas_aspectos_cualitativos_id	integer	extrajudicial
public	retenciones	retencion_id	integer	extrajudicial
public	retenciones_credito	retenciones_credito_id	integer	extrajudicial
public	retenciones_productos	retenciones_productos_id	integer	extrajudicial
public	riesgo_credito_columnas	columna_id	integer	extrajudicial
public	riesgo_credito_detalle	detalle_id	integer	extrajudicial
public	riesgo_mercado_columnas	columna_id	integer	extrajudicial
public	riesgo_mercado_detalle	detalle_id	integer	extrajudicial
public	rifas	id	integer	extrajudicial
public	rifas_boletos	id	integer	extrajudicial
public	rsdestino	rsdestino_id	integer	extrajudicial
public	saldo_diario	saldo_diario_id	bigint	extrajudicial
public	saldos_ahorro_diarios	id	integer	extrajudicial
public	saldos_diarios_cartera	saldo_diario_cartera_id	bigint	extrajudicial
public	sa_tmp_iarchivotransf	sa_tmp_iarchivotransf_id	integer	extrajudicial
public	scripts	scripts_id	integer	extrajudicial
public	seguimiento	id_seguimiento	integer	extrajudicial
public	seguimiento_comisiones_det	seguimiento_comisiones_det_id	integer	extrajudicial
public	seguimiento_doctos_checklist	id	integer	extrajudicial
public	seguimiento_estadistico	seguimiento_estadistico_id	integer	extrajudicial
public	seguimiento_fases	seguimiento_fases_id	integer	extrajudicial
public	seguimiento_referenciados	seguimiento_referenciados_id	integer	extrajudicial
public	seguimiento_referencias	seguimiento_referencias_id	integer	extrajudicial
public	seguimientos_compromisos	id_seg_compromiso	integer	extrajudicial
public	seguimientos_escenarios	id_seg_escenario	integer	extrajudicial
public	seguros	seguro_id	integer	extrajudicial
public	seguros_varios	seguros_varios_id	integer	extrajudicial
public	servicioftp	direccion	character varying	extrajudicial
public	servicios	id	integer	extrajudicial
public	shf_bitacora_envios	shf_bitacora_envio_id	bigint	extrajudicial
public	shf_comision	id_shf_tasas	integer	extrajudicial
public	shf_comportamiento	shf_comportamiento_id	bigint	extrajudicial
public	shf_consolidacion_informacion	id_shf_consolidacion_informacion	integer	extrajudicial
public	shf_datos_envio	shf_datos_envio_id	bigint	extrajudicial
public	shf_movimientos	id_shf_movimientos	integer	extrajudicial
public	shf_pagos	id_shf_pagos	integer	extrajudicial
public	shf_periodos	id_shf_periodo	integer	extrajudicial
public	shf_saldovencido	id_shf_saldovencido	integer	extrajudicial
public	shf_tasas	id_shf_tasas	integer	extrajudicial
public	simfaa_bitacora	id	integer	extrajudicial
public	simula_tabla_rangos	simula_tabla_rangos_id	integer	extrajudicial
public	simula_tabla_rangos_detalle	simula_tabla_rangos_detalle_id	integer	extrajudicial
public	socios	socios_id	integer	extrajudicial
public	sol_avales	sol_avales_id	integer	extrajudicial
public	sol_avales_paso	sol_avales_id	integer	extrajudicial
public	sol_esquemas_detalle	sol_esquemas_detalle_id	integer	extrajudicial
public	sol_evaluacion_variables	sol_evaluacion_variables_id	integer	extrajudicial
public	sol_garantes	sec	bigint	extrajudicial
public	sol_garantes_paso	sec	bigint	extrajudicial
public	solicitante	numero	character varying	extrajudicial
public	solicitante_08dic09	numero	character varying	extrajudicial
public	solicitante_correos	solicitante_correos_id	integer	extrajudicial
public	solicitante_domiciliar	solicitante_domiciliar_id	bigint	extrajudicial
public	solicitante_domiciliar_pagos	solicitante_domiciliar_pago_id	bigint	extrajudicial
public	solicitante_domicilios	solicitante_domicilio_id	integer	extrajudicial
public	solicitante_eliminado	numero	character varying	extrajudicial
public	solicitante_fosir	numero	character varying	extrajudicial
public	solicitante_inmueble	id_inmueble	integer	extrajudicial
public	solicitante_representantes	solicitante_representantes_id	integer	extrajudicial
public	solicitud_cambio_nip	solicitud_cambio_id	integer	extrajudicial
public	solicitudes	id_solicitud	bigint	extrajudicial
public	solicitudes_focir_origen	id_solicitud	bigint	extrajudicial
public	solicitudes_fosir	id_solicitud	bigint	extrajudicial
public	solicitudes_lote	lote_id	integer	extrajudicial
public	solicitudes_rentabilidad	id_solicitud	bigint	extrajudicial
public	solicitud_garantias	secllave	bigint	extrajudicial
public	solicitud_nogaleros	solicitud_id	integer	extrajudicial
public	solicitud_referencias	solicitud_referencias_id	integer	extrajudicial
public	solicitud_referencias_consultas	id	integer	extrajudicial
public	solicitud_subsidio	subsidio_id	integer	extrajudicial
public	sol_referencias	sec	integer	extrajudicial
public	spei_ahorro_programado	spei_ahorro_programado_id	integer	extrajudicial
public	spei_bitacora	bitacora_id	integer	extrajudicial
public	spei_causas_devolucion	id_devolucion	integer	extrajudicial
public	spei_conciliacion	spei_conciliacion_id	integer	extrajudicial
public	spei_conecta_envio	spei_conecta_envio_id	integer	extrajudicial
public	spei_conecta_recepcion	spei_conecta_recepcion_id	integer	extrajudicial
public	spei_email_transferencia	id_spei_outgoing	integer	extrajudicial
public	spei_horas_validas	spei_hora_valida_id	integer	extrajudicial
public	spei_incoming	folio_paquete	integer	extrajudicial
public	spei_incoming	folio	integer	extrajudicial
public	spei_incoming	id_institucion_ord	integer	extrajudicial
public	spei_incoming_historico	folio_paquete	integer	extrajudicial
public	spei_incoming_historico	id_institucion_ord	integer	extrajudicial
public	spei_incoming_historico	folio	integer	extrajudicial
public	spei_incoming_historico	fecha_captura	timestamp without time zone	extrajudicial
public	spei_instituciones	id_institucion	integer	extrajudicial
public	spei_modulos_aut	modulo_id	integer	extrajudicial
public	spei_outgoing	referencia_numerica	integer	extrajudicial
public	spei_outgoing_historico	id	integer	extrajudicial
public	spei_parametros	clave	character varying	extrajudicial
public	spei_referencia	spei_referencia_id	integer	extrajudicial
public	spei_request	id_seq	integer	extrajudicial
public	spei_request_historico	id_seq	integer	extrajudicial
public	spei_status_envio	id_status	integer	extrajudicial
public	spei_usuarios_productos_autorizados	spei_usuario_producto_autorizado_id	integer	extrajudicial
public	subramas_inversion	subrama_id	integer	extrajudicial
public	subsidio_apv	id	integer	extrajudicial
public	subsidio_apv_proyectos	id	integer	extrajudicial
public	subsidio_forma_ingreso	id	smallint	extrajudicial
public	subsidio_modalidad	id	smallint	extrajudicial
public	subsidio_montos	id_solicitud	bigint	extrajudicial
public	subsidio_porcentajes	subsidio_porcentajes_id	integer	extrajudicial
public	subsidio_programa	id	smallint	extrajudicial
public	subsidio_tipo_vivienda	id	smallint	extrajudicial
public	subsidio_ws_apartado	id	integer	extrajudicial
public	subsidio_ws_cancelacion	id	integer	extrajudicial
public	subsidio_ws_consulta	id	integer	extrajudicial
public	sucurales_bancarias	sucurales_bancarias_pk	integer	extrajudicial
public	sucurales_bancarias_region	sec	bigint	extrajudicial
public	sucursal_gestor	id	integer	extrajudicial
public	supervision	no_supervision	bigint	extrajudicial
public	supervision_imagenes	id	integer	extrajudicial
public	supervisores	supervisor_id	integer	extrajudicial
public	supervisores_oficiales	supervisores_oficiales_id	integer	extrajudicial
public	suspension_oficiales	oficial_id	integer	extrajudicial
public	tabla_rangos	rango_id	bigint	extrajudicial
public	tabla_rangos_detalle	tabla_rangos_detalle_id	integer	extrajudicial
public	tablero_indicadores	tablero_indicador_id	smallint	extrajudicial
public	tablero_indicadores_composicion_cartera	tablero_indicador_composicion_cartera_id	smallint	extrajudicial
public	tablero_indicadores_formulas	tablero_indicador_formula_id	smallint	extrajudicial
public	tablero_indicadores_formulas_det	tablero_indicador_formula_det_id	smallint	extrajudicial
public	tablero_indicadores_realizado	tablero_indicadores_realizado_id	integer	extrajudicial
public	tabulador_ahorro	tabulador_ahorro_id	integer	extrajudicial
public	tabulador_subsidio	tabulador_subsidio_id	smallint	extrajudicial
public	tabulador_subsidio_det	tabulador_subsidio_det_id	smallint	extrajudicial
public	tactiv	tipo	smallint	extrajudicial
public	tasas	clave	smallint	extrajudicial
public	techo_fuentes	techo_fuentes_id	integer	extrajudicial
public	tipo_auditoria	clave	character varying	extrajudicial
public	tipo_cambio	tipo_cambio_id	integer	extrajudicial
public	tipocredito	clave	character varying	extrajudicial
public	tipo_identificacion	id	integer	extrajudicial
public	tipos_activos	tipo_activo_id	integer	extrajudicial
public	tipos_cuentas_circulo	tipo_cuenta	character varying	extrajudicial
public	tipos_depositos	tipos_depositos_id	integer	extrajudicial
public	tipos_garantias	tipo_garantia_id	smallint	extrajudicial
public	tipos_gastos	tipo_gasto_id	integer	extrajudicial
public	tipos_movtos	tipos_movto_id	smallint	extrajudicial
public	tipos_movtos_aportaciones	tipo_movto_aportacion_id	integer	extrajudicial
public	tipos_nominas	id	numeric	extrajudicial
public	tipo_soc	clave	smallint	extrajudicial
public	tipos_sociedades	tipo_sociedad_id	integer	extrajudicial
public	tipo_visita	id	integer	extrajudicial
public	tmp_cobranza_reest	tmp_cobranza_reest_id	bigint	extrajudicial
public	tmp_concentrado_mesajes	tmp_concentrado_mesajes_id	integer	extrajudicial
public	tmp_control_calificacion	control	character varying	extrajudicial
public	tmp_credito_reest	control	character varying	extrajudicial
public	tmp_finiquito	acceso_id	bigint	extrajudicial
public	tmp_integracion_credito	tmp_integracion_credito_id	bigint	extrajudicial
public	tmp_mensaje_celular	id	integer	extrajudicial
public	tmp_pagares_reest	no_pagares	integer	extrajudicial
public	tmp_pagos_reest	sec	bigint	extrajudicial
public	trab_ant	trab_ant_id	integer	extrajudicial
public	transacciones_cero	id	bigint	extrajudicial
public	transacciones_versiones	transaccion_version_id	integer	extrajudicial
public	transferencias	transferencia_id	bigint	extrajudicial
public	trimestres	id	integer	extrajudicial
public	turnos	turno_id	smallint	extrajudicial
public	tygpersonas	persona_id	numeric	extrajudicial
public	tygpersonas_gastos	personas_gastos_id	numeric	extrajudicial
public	unidad	tipo	smallint	extrajudicial
public	unidades	num	smallint	extrajudicial
public	usuario_ofi_cred_rel	usuario_ofi_cred_rel_id	integer	extrajudicial
public	usuario_responsabilidad	usuario_responsabilidad_id	integer	extrajudicial
public	usuarios	usuario_id	integer	extrajudicial
public	usuarios_extra(respaldo)	usuario_id	integer	extrajudicial
public	usuarios_menus	menu_id	integer	extrajudicial
public	usuarios_menus	usuario_id	integer	extrajudicial
public	usuarios_tabla	usuario_id	integer	extrajudicial
public	vacaciones	vacaciones_id	integer	extrajudicial
public	validaciones_nubarium	id	integer	extrajudicial
public	validaciones_tratamiento	validaciones_tratamiento_id	integer	extrajudicial
public	variables	clave	smallint	extrajudicial
public	veinte	num	smallint	extrajudicial
public	venta	venta_id	integer	extrajudicial
public	ventas	id_venta	integer	extrajudicial
public	versiones	versiones_id	integer	extrajudicial
public	version_layout_columnas	id	integer	extrajudicial
public	version_layout_detalle	id	integer	extrajudicial
public	viaticos	viaticos_id	integer	extrajudicial
public	zona	clave	character varying	extrajudicial
public	zona_cat_prin	id	integer	extrajudicial
public	zona_comercial	id	integer	extrajudicial
public	zona_economica	zona_economica_id	integer	extrajudicial
public	zona_principal	id	integer	extrajudicial
public	zonas_sucursales	id	integer	extrajudicial
public	zona_telefonia	zona_telefonia_id	integer	extrajudicial
plasticos	plarchivo_retorno_detallado_estatus	id	integer	cero
plasticos	plarchivo_retorno_estatus	id	integer	cero
plasticos	plbitacora_archivo_distribucion	id	bigint	cero
plasticos	plbitacora_ws_dock	id	bigint	cero
plasticos	plbit_incomming	id	bigint	cero
plasticos	plbit_outgoing	id	bigint	cero
plasticos	plconfiguraciones_asppago	id	bigint	cero
plasticos	plconsecutivo_pan	id	bigint	cero
plasticos	plcuenta_pan	id	bigint	cero
plasticos	pldirecciones_entrega	id	bigint	cero
plasticos	plempresas	id	integer	cero
plasticos	plestatus_tarjetas	estatus_tarjetas_id	bigint	cero
plasticos	pllayout_stat06	id	integer	cero
plasticos	pllayout_stat07	id	integer	cero
plasticos	pllayout_trailer_stat06	id	integer	cero
plasticos	pllayout_trailer_stat07	id	integer	cero
plasticos	plmarcas_pan	id	integer	cero
plasticos	plmovimientos_claves	id	bigint	cero
plasticos	plmunicipios	id	integer	cero
plasticos	plobservaciones_pan	id	bigint	cero
plasticos	plproveedores	proveedor_id	bigint	cero
plasticos	plsucursal_pan	id	bigint	cero
plasticos	pltransacciones_bitacora	id	integer	cero
plasticos	plvalidacion_correo	id	bigint	cero
pld	pldcat_actividad	id	bigint	cero
pld	pldcat_ahorros	id	bigint	cero
pld	pldcat_frecuencia	id	bigint	cero
pld	pldcat_giro	id	bigint	cero
pld	pldcat_ingresos	id	bigint	cero
pld	pldcat_objetivo	id	bigint	cero
pld	pldcat_ocupacion	id	bigint	cero
pld	pldformulario	id	bigint	cero
productos	prcal_int	id	integer	cero
productos	prcomisiones	id	bigint	cero
productos	prcomisiones_ahorro	id	integer	cero
productos	prcomisiones_atraso	id	integer	cero
productos	prcondiciones_productos	id	integer	cero
productos	prdfestivo	dfestivo_id	integer	cero
productos	prdocumentos_ahorro	id	integer	cero
productos	presquema_contable	id	integer	cero
productos	prpenalizacion	id	integer	cero
productos	prproductos	id	integer	cero
productos	prproductos_ahorro	id	integer	cero
productos	prproductos_ahorro_datos	id	integer	cero
productos	prproductos_detalle	id	integer	cero
productos	prrangos_montos_linea	id	integer	cero
productos	prrangos_rendimiento	id	integer	cero
productos	prrendimiento_ahorro	id	integer	cero
productos	prrequisitos	id	integer	cero
productos	prrequisitos_ahorro	id	integer	cero
productos	prtasas	id	integer	cero
productos	prtipos_productos_ahorro	id	integer	cero
public	conf_data_reporte_edomovimientos	id	integer	cero
public	fl_indicadores_cartera_mensual	id	bigint	cero
public	fl_indicadores_cartera_mensual_historico	id	bigint	cero
public	prcolonia	colonia_id	bigint	cero
public	prestado	estado_id	integer	cero
public	prlocalidad	localidad_id	bigint	cero
public	prmunicipio	municipio_id	bigint	cero
public	repositorio_imagenes	id	bigint	cero
public	saldos_participantes_blu	id	integer	cero
public	scripts	scripts_id	integer	cero
public	spei_instituciones	id_institucion	integer	cero
reportes	edocuenta_amortizaciones	id	bigint	cero
reportes	edocuenta_comisiones	id	bigint	cero
reportes	edocuenta_condusef	id	bigint	cero
reportes	edocuenta_credito	id	bigint	cero
reportes	edocuenta_datos	id	bigint	cero
reportes	edocuenta_pagos	id	bigint	cero
reportes	edocuenta_total_liquidar	id	bigint	cero
reportes	edocuenta_total_pagar	id	bigint	cero
reportes	edocuenta_vencimientos	id	bigint	cero
reportes	periodos_congelados	id	integer	cero
reportes	reacum_mes_actual_sucursal	id	integer	cero
reportes	reacum_mes_sucursal	id	integer	cero
reportes	reedocuenta_archivos	id	integer	cero
reportes	reedocuenta_linea_amortizaciones	id	integer	cero
reportes	reedocuenta_linea_amort_pag	id	integer	cero
reportes	reedocuenta_linea_amort_ven	id	integer	cero
reportes	reedocuenta_linea_comisiones	id	integer	cero
reportes	reedocuenta_linea_com_pag	id	integer	cero
reportes	reedocuenta_linea_com_ven	id	integer	cero
reportes	reedocuenta_linea_datos	id	integer	cero
reportes	reedocuenta_linea_disposiciones	id	integer	cero
reportes	reedocuenta_linea_disp_pend	id	integer	cero
reportes	reedocuenta_linea_resumen	id	integer	cero
reportes	reedocuenta_reportes	id	bigint	cero
reportes	rereportes	id	integer	cero
reportes	resumen	id	bigint	cero
seguimiento_cartera	scseguimiento	id	integer	cero
seguimiento_cartera	sctipos_gestion	id	integer	cero
seguimiento_cartera	sctipos_involucrados	id	integer	cero
seguimiento_cartera	sctipos_resultado	id	integer	cero
seguridad	bit_envio_sms	id	bigint	cero
seguridad	codigos_2fa	id_codigo	bigint	cero
seguridad	contrasena_usuario	id	bigint	cero
seguridad	seaccion	id	bigint	cero
seguridad	seambientes	id	integer	cero
seguridad	seauditoria	id	bigint	cero
seguridad	seauditoria_consumo_ws	id	bigint	cero
seguridad	seauditoria_consumo_ws_historico	id	bigint	cero
seguridad	seauditoria_historico	id	bigint	cero
seguridad	seautenticado	id	bigint	cero
seguridad	secanal	id	bigint	cero
seguridad	seconsecutivo_referencia	id	integer	cero
seguridad	seestatus	id	character varying	cero
seguridad	segrupo	id	bigint	cero
seguridad	segrupoempleado	id	bigint	cero
seguridad	segrupoperfiles	id	bigint	cero
seguridad	segrupo_puesto	id	bigint	cero
seguridad	sehorario	id	bigint	cero
seguridad	sehosts	id	integer	cero
seguridad	seincode_cat_modulos	id	integer	cero
seguridad	seincode_proceso	id	bigint	cero
seguridad	sematrizseg	id	bigint	cero
seguridad	semensaje	id	bigint	cero
seguridad	seperfil	id	bigint	cero
seguridad	seperfiles_aplicaciones	id	bigint	cero
seguridad	seperfil_matrizseg	id	integer	cero
seguridad	seperfil_puesto	id	bigint	cero
seguridad	seperfil_trans	id	bigint	cero
seguridad	seperfiltrxs	id	bigint	cero
seguridad	seservicios_activos	id	bigint	cero
seguridad	setipomensaje	id	bigint	cero
seguridad	setransaccion	id	bigint	cero
seguridad	setransaccion_puesto	id	integer	cero
seguridad	seusr_term	id	bigint	cero
seguridad	seusuarios_portal	id	integer	cero
seguros	secobertura	id	bigint	cero
seguros	secobertura_detalles	id	bigint	cero
seguros	sedatos_seguros	id	bigint	cero
seguros	seesquema_contable_seguros	id	integer	cero
seguros	seestatus	id	bigint	cero
seguros	seseguros	id	bigint	cero
sic	bit_autoriza	bit_autoriza_id	integer	cero
sic	cat_actividades_pronafim	clave	integer	cero
sic	cat_detalle_scoring	id	smallint	cero
sic	cat_empresas	clave	bigint	cero
sic	cat_referencias	referencia_id	smallint	cero
sic	cat_resultado	resultado_id	smallint	cero
sic	cat_resultado_scoring	id	integer	cero
sic	circulo_accionistas_avales	circulo_accionistas_avales_id	integer	cero
sic	circulo_califica	circulo_califica_id	integer	cero
sic	circulo_comercial	circulo_comercial_id	integer	cero
sic	circulo_consultas_efectuadas	circulo_consultas_efectuadas_id	integer	cero
sic	circulo_cuentas	circulo_cuentas_id	integer	cero
sic	circulo_datos_generales	circulo_datos_generales_id	integer	cero
sic	circulo_declarativa	circulo_declarativa_id	integer	cero
sic	circulo_domicilios	circulo_domicilios_id	integer	cero
sic	circulo_empleos	circulo_empleos_id	integer	cero
sic	circulo_envios	circulo_envios_id	integer	cero
sic	circulo_errores	circulo_errores_id	integer	cero
sic	circulo_hawk	circulo_hawk_id	integer	cero
sic	circulo_hawk_hr	circulo_hawk_id	integer	cero
sic	circulo_historia	circulo_historia_id	integer	cero
sic	circulo_personas	circulo_personas_id	integer	cero
sic	circulo_scoring	id	bigint	cero
sic	consultas_circulo	folioconsulta	bigint	cero
sic	consultas_solicitante	id	integer	cero
sic	detalle_circulo_scoring	id	integer	cero
sic	motivo_autoriazacion	id	smallint	cero
sic	seguimiento_referencias	seguimiento_referencias_id	integer	cero
sic	solicitud_referencias	solicitud_referencias_id	integer	cero
solicitud	soconceptos_pld	id	integer	cero
solicitud	sodatos_solicitud	id	integer	cero
solicitud	sodocumentos	id	integer	cero
solicitud	sodocumentos_productos	id	integer	cero
solicitud	sodomiciliacion	id	integer	cero
solicitud	soestatus	id	integer	cero
solicitud	soexpediente	id	integer	cero
solicitud	sorequisitos_solicitud	id	integer	cero
solicitud	sorequisitos_solicitud_historico	id	integer	cero
solicitud	sosolicitudes	id	integer	cero
solicitud	sosol_pld	id	integer	cero
sucursales	suestatus	id	integer	cero
sucursales	suregistro_bitacora	id	integer	cero
sucursales	suregistro_usuario	id	integer	cero
sucursales	suregistro_usuario_historico	id	integer	cero
public	acceso_resp_funciones	id_acceso_resp_funciones	integer	procrea
public	acceso_responsabilidades	acceso_responsabilidades_id	integer	procrea
public	accesos	acceso_id	integer	procrea
public	acceso_usuarios	id	integer	procrea
public	accionistas	accionista_id	integer	procrea
public	accionistas_parientes	accionistas_parientes_id	integer	procrea
public	accionistas_trab_ant	accionistas_trab_ant_id	integer	procrea
public	acgestor_asesor	id	integer	procrea
public	acta_adva	acta_adva_id	integer	procrea
public	actividades	actividad_id	integer	procrea
public	activos	activo_id	integer	procrea
public	activos_asignadoa	id_asignadoa	numeric	procrea
public	activos_auto	id	character varying	procrea
public	activos_bajaactivos	id_bajaactivos	numeric	procrea
public	activos_cat_computo	id	numeric	procrea
public	activos_cat_mobiliarioyequipo	id	numeric	procrea
public	activos_cat_motivos	id	character varying	procrea
public	activos_cat_telecomunicaciones	id	numeric	procrea
public	activos_cat_tipo	id_cat_tipo	numeric	procrea
public	activos_cat_transporte	id	numeric	procrea
public	activos_computo	id	numeric	procrea
public	activos_folio_asp	id	integer	procrea
public	activos_folio_opciones	id	integer	procrea
public	activos_mantenimiento	activos_mantenimiento_id	integer	procrea
public	activos_mobiliarioyequipo	id	numeric	procrea
public	activos_solicitudes_inventario	activo_solicitud_inventario_id	integer	procrea
public	activos_telecomunicaciones	id	numeric	procrea
public	activos_transporte	id	numeric	procrea
public	activos_traslado	activos_traslado_id	integer	procrea
public	acumulado_deposito_ahorro	acumulado_deposito_ahorro_id	bigint	procrea
public	acumulado_pago_credito	acumulado_pago_credito_id	bigint	procrea
public	acumulado_retiro_ahorro	acumulado_retiro_ahorro_id	bigint	procrea
public	adm_ejecutable	ejecutable_id	numeric	procrea
public	agente	clave	character varying	procrea
public	agente_proveedores	agente_proveedores_id	integer	procrea
public	ahconceptos_dat_prod	id	integer	procrea
public	ahorro_asociados	ahorro_asociados_id	integer	procrea
public	ahorro_auditoria_asimilable	id	integer	procrea
public	ahorro_avisos_retiro	aviso_id	integer	procrea
public	ahorro_beneficiarios	ahorro_beneficiarios_id	integer	procrea
public	ahorro_bitacora	ahorro_bitacora_id	integer	procrea
public	ahorro_bitacora_ventanilla	ahorro_bitacora_ventanilla_id	integer	procrea
public	ahorro_bit_autoriza	ahorro_bit_autoriza_id	integer	procrea
public	ahorro_bit_autoriza_datos	ahorro_bit_autoriza_id	bigint	procrea
public	ahorro_bit_beneficiarios	ahorro_bit_beneficiarios_id	integer	procrea
public	ahorro_capitalizar_rendimientos	id	integer	procrea
public	ahorro_casos_rendimientos	id	bigint	procrea
public	ahorro_cat_resp	id	integer	procrea
public	ahorro_contrato	ahorro_contrato_id	integer	procrea
public	ahorro_contrato_cancelado	ahorro_contrato_cancelado_id	integer	procrea
public	ahorro_contrato_datos	id	integer	procrea
public	ahorro_contrato_doctos	ahorro_contrato_doctos_id	integer	procrea
public	ahorro_contrato_respaldo	ahorro_contrato_id	integer	procrea
public	ahorro_corte	ahorro_corte_id	integer	procrea
public	ahorro_cuestionario_resp	id	bigint	procrea
public	ahorro_cuestionario_resp_ext	id	bigint	procrea
public	ahorro_cuest_resp	id	integer	procrea
public	ahorro_deposito	deposito_id	integer	procrea
public	ahorro_deposito_detalles	ahorro_deposito_detalle_id	integer	procrea
public	ahorro_destinos_tanda	id	integer	procrea
public	ahorro_disposiciones	id	integer	procrea
public	ahorro_doctos_expedientes	id	integer	procrea
public	ahorro_doctos_expedientes_lanapay	id	integer	procrea
public	ahorro_doctos_imprimir	ahorro_doctos_imprimir_id	integer	procrea
public	ahorro_edocuenta	ahorro_edocuenta_id	integer	procrea
public	ahorro_edocuenta_estatus	id	integer	procrea
public	ahorro_expediente	id	integer	procrea
public	ahorro_garantias	control	character varying	procrea
public	ahorro_garantias_cancelado	ahorro_garantias_cancelado_id	integer	procrea
public	ahorro_garantias_disposiciones	movimiento_id	integer	procrea
public	ahorro_ide_valores	ahorro_ide_valores_id	integer	procrea
public	ahorro_imprime_edocuenta	ahorro_imprime_edocuenta_id	integer	procrea
public	ahorro_imprime_edocuenta_adicional	ahorro_imprime_edocuenta_id	bigint	procrea
public	ahorro_imprime_edocuenta_comisionistas	id	bigint	procrea
public	ahorro_imprime_edocuenta_condusef	ahorro_imprime_edocuenta_condusef_id	integer	procrea
public	ahorro_imprime_edocuenta_credito	ahorro_imprime_edocuenta_credito_id	integer	procrea
public	ahorro_imprime_edocuenta_detalle	ahorro_imprime_edocuenta_detalle_id	integer	procrea
public	ahorro_isr_asimilable	id	integer	procrea
public	ahorro_isr_valores	ahorro_isr_valores_id	integer	procrea
public	ahorro_lista_doctos	ahorro_lista_doctos_id	integer	procrea
public	ahorro_metas	id	integer	procrea
public	ahorro_metas_detalle	id	integer	procrea
public	ahorro_motivos_no_reinvertir	id	integer	procrea
public	ahorro_movimientos	movimiento_id	smallint	procrea
public	ahorro_movimientos_cero	id	integer	procrea
public	ahorro_no_reinvertir	id	integer	procrea
public	ahorro_pagares	pagare_id	integer	procrea
public	ahorro_pagoscredito	deposito_id	integer	procrea
public	ahorro_producto_datos	id	bigint	procrea
public	ahorro_rangos_rendimiento	ahorro_rangos_rendimiento_id	integer	procrea
public	ahorro_referencias	id	integer	procrea
public	ahorro_rendimiento	rendimiento_id	integer	procrea
public	ahorro_rendimiento_vigente	rendimiento_vigente_id	integer	procrea
public	ahorro_renovaciones	renovacion_id	integer	procrea
public	ahorro_requisitos	id	bigint	procrea
public	ahorro_requisitos_datos	ahorro_contrato_id	integer	procrea
public	ahorro_retenciones	id	integer	procrea
public	ahorro_retenciones_apertura	ahorro_retenciones_apertura_id	integer	procrea
public	ahorro_retenciones_corte	ahorro_retenciones_corte_id	integer	procrea
public	ahorro_saldos	ahorro_saldos_id	integer	procrea
public	ahorro_saldos_mensual	id	integer	procrea
public	ahorro_sec_resp	id	integer	procrea
public	ahorro_tipo_auditoria	clave	character varying	procrea
public	ahorro_transferencias	id	integer	procrea
public	alertas_cambio_datos	id	bigint	procrea
public	almacen	almacen_id	integer	procrea
public	almacen_inventario	almacen_inventario_id	integer	procrea
public	analisis_calificaciones	analisis_calificacion_id	integer	procrea
public	analisis_informativo_nogaleros	id_solicitud	bigint	procrea
public	analisis_modulos	analisis_modulos_id	smallint	procrea
public	anexo_balance_columnas	anexo_id	integer	procrea
public	anexo_balance_ctasdet	anexo_id	integer	procrea
public	anexo_balance_ctasorden	anexo_id	integer	procrea
public	anexo_balance_ctassal	anexo_balance_ctassal_id	integer	procrea
public	anexo_balance_detalle	anexo_det	integer	procrea
public	anexo_balance_saldos	anexo_balance_saldos_id	integer	procrea
public	anexo_cambios_columnas	anexo_id	integer	procrea
public	anexo_cambios_detalle	anexo_det	integer	procrea
public	anexo_cambios_saldos	anexo_cambios_saldos_id	integer	procrea
public	anexo_estado_columnas	anexo_id	integer	procrea
public	anexo_estado_detalle	anexo_det	integer	procrea
public	anexo_estado_saldos	anexo_estado_saldos_id	integer	procrea
public	anexo_r03c0331	anexo_id	integer	procrea
public	anexo_r03c0331_detalle	anexo_det_id	integer	procrea
public	anexo_r03c0331_saldos	anexo_r03c0331_saldos_id	integer	procrea
public	anexo_r08a0811	anexo_id	integer	procrea
public	anexo_r08a0811_detalle	anexo_det_id	integer	procrea
public	anexo_r08a0811_saldos	anexo_r08a0811_saldos_id	integer	procrea
public	anexo_r08a0815	anexo_id	integer	procrea
public	anexo_r08a0815_detalle	anexo_det_id	integer	procrea
public	anexo_r08a0815_saldos	anexo_r08a0815_saldos_id	integer	procrea
public	anexo_r08a0815_vencimientos	anexo_r08a0815_vencimientos_id	integer	procrea
public	anexo_r09c0922	anexo_id	integer	procrea
public	anexo_r09c0922_detalle	anexo_det_id	integer	procrea
public	anexo_r09c0922_saldos	anexo_r09c0922_saldos_id	integer	procrea
public	anexo_r20a2011	anexo_id	integer	procrea
public	anexo_r21a211_columnas	anexo_id	integer	procrea
public	anexo_r21a211_detalle	anexo_det	integer	procrea
public	anexo_variaciones_columnas	anexo_id	integer	procrea
public	anexo_variaciones_detalle	anexo_det	integer	procrea
public	anexo_variaciones_saldos	anexo_variaciones_saldos_id	integer	procrea
public	apartado	control	character varying	procrea
public	aplicaciones	aplicacion_id	integer	procrea
public	aplicacion_visita	id	integer	procrea
public	aportacion_inicial_sol	aportacion_inicial_sol_id	integer	procrea
public	asignacion_cartera_bitacora	id	integer	procrea
public	asignacion_cheque	asignacion_cheque_id	integer	procrea
public	asignacion_fuentes_auditoria	asignacion_fuentes_auditoria_id	bigint	procrea
public	asignacion_movimiento	asignacion_movimiento_id	integer	procrea
public	asignacion_movimiento_detalles	asignacion_movimiento_detalles_id	integer	procrea
public	asistencias_registradas	id	integer	procrea
public	aud_contingencia_token	id	integer	procrea
public	auditoria_cobranza	auditoria_cobranza_id	integer	procrea
public	auditoria_evaluaciones_solicitudes	auditoria_evaluaciones_solicitudes_id	integer	procrea
public	auditoria_pagos	auditoria_pagos_id	integer	procrea
public	auditoria_pagos_aportaciones	auditoria_pagos_aportaciones_id	integer	procrea
public	auditoria_registro_visita_dom	id	integer	procrea
public	auditoria_solicitudes	auditoria_solicitudes_id	bigint	procrea
public	autorizaciones	autorizaciones_id	integer	procrea
public	autorizaciones_solicitante	autorizaciones_solicitante_id	integer	procrea
public	autoriza_credito	autoriza_credito_id	integer	procrea
public	autorizar_cambio_sucursal	id	integer	procrea
public	aval	control	character varying	procrea
public	avales	aval_id	bigint	procrea
public	ayr_basilea	id	integer	procrea
public	ayr_califro	id	integer	procrea
public	ayr_eventos	id	integer	procrea
public	ayr_eventos_basilea	id	integer	procrea
public	ayr_lineas_negocios	id	integer	procrea
public	ayr_niveles_impactos	id	integer	procrea
public	ayr_ocurrencias	id	integer	procrea
public	ayr_procesos	id	integer	procrea
public	ayr_subprocesos	id	integer	procrea
public	ayr_tipos_eventos	id	integer	procrea
public	ayr_tipos_impactos	id	integer	procrea
public	balance_general_columnas	columna_id	integer	procrea
public	balance_general_detalle	detalle_id	integer	procrea
public	bancos_conciliacion	bancos_conciliacion_id	integer	procrea
public	bancos_conciliacion_ref	bancos_conciliacion_ref_id	integer	procrea
public	bancos_tabulador_comisiones	id	integer	procrea
public	beneficiarios_registrados	id	integer	procrea
public	beneficiarios_seguro	beneficiarios_seguro_id	integer	procrea
public	bitacora	sec	bigint	procrea
public	bitacora_calculo_credito	id	bigint	procrea
public	bitacora_cierre_diario	id	bigint	procrea
public	bitacora_cuentas	bitacora_cuentas_id	integer	procrea
public	bitacora_doctos	bitacora_docto_id	integer	procrea
public	bitacora_operaciones_corresponsal	folio	integer	procrea
public	bitacora_programacion_calculo	bitacora_programacion_calculo_id	integer	procrea
public	bitacora_sesion	bitacora_sesion_id	integer	procrea
public	bitacora_simulacion	id	bigint	procrea
public	bitacora_simulacion2	id	bigint	procrea
public	bitacora_simulacion2FAIL	id	bigint	procrea
public	bit_acumulados	bit_acumulados_id	integer	procrea
public	bit_autoriza	bit_autoriza_id	integer	procrea
public	bit_envio_sms	id	bigint	procrea
public	bit_poliza	sec	integer	procrea
public	bit_prov	sec	bigint	procrea
public	bit_rechum	bit_rechum_id	integer	procrea
public	bolsa_trabajo_datos	id	integer	procrea
public	bolsa_trabajo_datos_empleos	id	integer	procrea
public	estatus_retenciones	id	integer	procrea
public	bolsa_trabajo_datos_empleos_actividades	id	integer	procrea
public	boveda_tipo_operacion	id	integer	procrea
public	buro_bitacora	buro_id	integer	procrea
public	buro_calificaciones	buro_calificaciones_id	integer	procrea
public	buro_corte	buro_corte_id	integer	procrea
public	buro_datos_detalle	control	character varying	procrea
public	buro_desactualizadas_errores	id	integer	procrea
public	buro_desactualizadas_recibidas	id	integer	procrea
public	buro_desactualizadas_recibidas_morales	id	integer	procrea
public	buro_desactualizadas_respuesta	id	integer	procrea
public	buro_empleos	buro_empleo_id	integer	procrea
public	buro_errores	buro_errores_id	integer	procrea
public	buro_errores_tmp	buro_errores_tmp_id	integer	procrea
public	buro_escribe	buro_escribe_id	integer	procrea
public	buro_escribe_tmp	buro_escribe_tmp_id	integer	procrea
public	buro_giros	clave_giro	character varying	procrea
public	buro_moral_corte	buro_id	integer	procrea
public	buro_nombres	control	character varying	procrea
public	buro_nombres	id_solicitante	character varying	procrea
public	buro_nombres_tmp	id_solicitante	character varying	procrea
public	buro_nombres_tmp	control	character varying	procrea
public	buro_saldos	buro_saldos_id	integer	procrea
public	buro_saldos_tmp	buro_saldos_tmp_id	integer	procrea
public	buro_tipo_contrato	buro_tipo_contrato_id	integer	procrea
public	cadenas_inversion	cadena_id	integer	procrea
public	cajas	caja_id	smallint	procrea
public	cajas_usuarios	cajas_usuarios_id	integer	procrea
public	calculo_cierre_cred_det	id	bigint	procrea
public	calculo_cierre_parametros	id	bigint	procrea
public	calculo_cierre_proceso	id	bigint	procrea
public	calculo_fechas_programadas	id	bigint	procrea
public	calculo_fechas_programadas_historico	id	bigint	procrea
public	calculos_comisiones	calculos_comisiones_id	integer	procrea
public	calculos_comisiones_det	calculos_comisiones_det_id	integer	procrea
public	calculos_comisiones_fact_repago_advo_det	id	integer	procrea
public	calculos_comisiones_fact_repago_det	id	integer	procrea
public	calculos_comisiones_plan_recuperacion	id	integer	procrea
public	calculos_comisiones_promedio	calculos_comisiones_promedio_id	integer	procrea
public	calculos_comisiones_region	calculos_comisiones_region_id	integer	procrea
public	calculos_metas_colocacion_vencida_det	calculos_metas_colocacion_vencida_det_id	integer	procrea
public	calc_v_tmprangovencido_corte_0	calc_v_tmprangovencido_corte_0_id	integer	procrea
public	calc_v_tmprangovencido_corte_extra	calc_v_tmprangovencido_corte_0_id	integer	procrea
public	calendario_rees	num_calendario_s	bigint	procrea
public	calificacion_analisis_cuantitativo	cal_ana_cuan_id	integer	procrea
public	calificacion_creditos_productos	calificacion_credito_producto_id	bigint	procrea
public	calificacion_experiencia_pago	calificacion_experiencia_pago_id	integer	procrea
public	calificacion_individual_nivelriesgo	calificacion_individual_nivelriesgo_id	integer	procrea
public	calificacion_nivelriesgo	calificacion_id	integer	procrea
public	calificacion_productos	calificacion_id	integer	procrea
public	calificacion_riesgo_finan	calificacion_riesgo_finan_id	integer	procrea
public	calificacion_riesgo_indu	calificacion_riesgo_indu_id	integer	procrea
public	campanias	id	integer	procrea
public	campos_tabla	campos_tabla_id	integer	procrea
public	campos_validar	campos_validar_id	integer	procrea
public	campos_validar_detalle	campos_validar_detalles_id	integer	procrea
public	capacidad_pago	id	integer	procrea
public	capital_neto_columnas	columna_id	integer	procrea
public	capital_neto_detalle	detalle_id	integer	procrea
public	carreras	id	numeric	procrea
public	cartera	cartera_id	integer	procrea
public	cartera_moras	cartera_mora_id	integer	procrea
public	cartera_moras_det	cartera_mora_det_seq	integer	procrea
public	cartera_vencida_oficial	id	integer	procrea
public	cartera_vencida_oficial_historico	id	integer	procrea
public	cartera_vencida_oficial_plan_regula_recupera	id	integer	procrea
public	carteraxoficial	id	integer	procrea
public	carteraxoficial_abr	id	integer	procrea
public	carteraxoficial_enero	id	integer	procrea
public	carteraxoficial_febrero	id	integer	procrea
public	carteraxoficial_marzo	id	integer	procrea
public	carteraxoficial_mayo	id	integer	procrea
public	castigo_venta_cartera_columnas	columna_id	integer	procrea
public	cat_actividades_pronafim	clave	integer	procrea
public	cat_agen	cmpioagenc	smallint	procrea
public	catalogoestado	id_estado	numeric	procrea
public	cat_analisis_riesgo	analisis_id	smallint	procrea
public	cat_area_evaluar	id_area	smallint	procrea
public	cat_areas	cat_areas_id	integer	procrea
public	cat_aspectos_cualitativos	id	integer	procrea
public	cat_baja_personal	id	integer	procrea
public	cat_bancos	cat_banco_id	smallint	procrea
public	cat_buckets	id	integer	procrea
public	cat_buckets_empleados	id	integer	procrea
public	cat_calificaciones	cat_calificacion_id	integer	procrea
public	cat_cambio_datos	id	bigint	procrea
public	cat_canales	id	integer	procrea
public	cat_cargos_pm	id	integer	procrea
public	cat_ciclo	clave	smallint	procrea
public	cat_clasificaciones	id	integer	procrea
public	cat_clavescnbv	id	bigint	procrea
public	cat_clavesfnd	id	bigint	procrea
public	cat_clavespld	id	bigint	procrea
public	cat_codigos_banamex_citidirect	id	integer	procrea
public	cat_comites	cat_comite_id	integer	procrea
public	cat_como_entero	id	smallint	procrea
public	cat_compania_tel	id_cat_compania_tel	integer	procrea
public	cat_comprobantes	cat_comprobante_id	integer	procrea
public	cat_concepto_ingresos_simplificada	id	integer	procrea
public	cat_conceptos	id	integer	procrea
public	cat_contrato_programa	id	integer	procrea
public	cat_cred_etiq	id	integer	procrea
public	cat_creditos	clave	smallint	procrea
public	cat_cumplimientos	cat_cumplimiento_id	integer	procrea
public	cat_derecho_arco	id	integer	procrea
public	cat_destinos_finrural	cat_des_finrural_id	integer	procrea
public	cat_destinos_pronafim	destino_credito_id	integer	procrea
public	cat_detalle_scoring	id	smallint	procrea
public	cat_dictamen	clave	smallint	procrea
public	cat_doc_compro_poder	id	integer	procrea
public	cat_documentos_comprobatorios	id	integer	procrea
public	cat_domicilios	cat_domicilio_id	integer	procrea
public	cat_empresas	clave	bigint	procrea
public	cat_empresas_buro	id	integer	procrea
public	cat_estador	estador_id	smallint	procrea
public	cat_estatus_ahorro	id	integer	procrea
public	cat_estatus_alerta_cuenta	id	integer	procrea
public	cat_estatus_prospecto_simplificada	id	integer	procrea
public	cat_estatus_solicitud	id	integer	procrea
public	cat_estudios	clave	smallint	procrea
public	cat_etapa_seg	id	integer	procrea
public	cat_etapas_gpos	gpo_etapa	integer	procrea
public	cat_etapas_prospecto_simplificada	id	integer	procrea
public	cat_examenes	id_examen	smallint	procrea
public	cat_experiencia_pagos	experiencia_pagos_id	integer	procrea
public	cat_factores_riesgo	id	bigint	procrea
public	cat_fideicomisos	cat_fideicomiso_id	integer	procrea
public	cat_frecuencia	cat_frecuencia_id	integer	procrea
public	cat_gastos	clave	smallint	procrea
public	cat_gastos_actividad_prductiva	id_gastos_actividad_prductiva	integer	procrea
public	cat_giros	id	smallint	procrea
public	cat_herramientas	id	integer	procrea
public	cat_identificadores	id	integer	procrea
public	catinsti	cinsinstit	smallint	procrea
public	catinsti_formas_pagos	catinsti_formas_pagos_id	integer	procrea
public	cat_lista_doctos	id	smallint	procrea
public	cat_medio_respuesta_arco	id	integer	procrea
public	cat_medios_reclutamiento	clave	integer	procrea
public	cat_meses_programa	id	integer	procrea
public	cat_mod_contacto	id	smallint	procrea
public	cat_modulos	id	integer	procrea
public	cat_motivo_baja	cat_motivo_baja_id	smallint	procrea
public	catmpio	cmpiompio	smallint	procrea
public	cat_niveles_perfiles	cat_nivel_perfil_id	integer	procrea
public	cat_niveles_suc	id	integer	procrea
public	cat_nivel_intereses	nivel_interes_id	integer	procrea
public	catofici	coficlave	smallint	procrea
public	cat_operaciones_ci	operaciones_ci_id	integer	procrea
public	cat_operaciones_cnbv	operaciones_cnbv_id	integer	procrea
public	cat_operaciones_contratadas	id	integer	procrea
public	cat_operaciones_pagina_cat	id	integer	procrea
public	cat_parametro_ven	cat_parametro_ven_id	smallint	procrea
public	cat_participantes	id	bigint	procrea
public	cat_periodos	cat_periodo_id	integer	procrea
public	cat_plazo_credito	id	integer	procrea
public	cat_plazos	id	integer	procrea
public	cat_porc_redis	id	bigint	procrea
public	cat_programa_amort_pag	id	integer	procrea
public	cat_rango_gastos_cobranza	id	integer	procrea
public	cat_rangos	cat_rangos_id	integer	procrea
public	cat_rangos_dias_programas	id	integer	procrea
public	cat_razon_rechazo	id	smallint	procrea
public	cat_referencias	referencia_id	smallint	procrea
public	cat_regiones_nivel	id	integer	procrea
public	cat_relacion	id	integer	procrea
public	cat_relacion_sol_asp	id	integer	procrea
public	cat_reservas	cat_reserva_id	integer	procrea
public	cat_resultado	resultado_id	smallint	procrea
public	cat_resultado_scoring	id	integer	procrea
public	cat_roles_pronafim	rol_en_hogar_id	integer	procrea
public	cat_sectores	cat_secor_id	integer	procrea
public	cat_seguimiento_candidatos	clave	integer	procrea
public	cat_seguros	seguro_id	integer	procrea
public	cat_sic_tipo_oper	id	integer	procrea
public	cat_situacion_estableci	situacion_esta_id	integer	procrea
public	cat_sofipos	id	integer	procrea
public	cat_subclasificaciones	id	integer	procrea
public	cat_subproductos	id	integer	procrea
public	cat_supervision	id	integer	procrea
public	cat_tabulador_ahorro	cat_tabulador_ahorro_id	integer	procrea
public	cat_telefonos	id_cat_telefono	integer	procrea
public	cat_telefonos_conv	cat_telefenos_conv_id	integer	procrea
public	cat_tipo	id_tipo	smallint	procrea
public	cat_tipo_actividad_simplificada	id	integer	procrea
public	cat_tipo_comision_simplificada	id	integer	procrea
public	cat_tipo_comp	clave	integer	procrea
public	cat_tipo_comprobacion	id	integer	procrea
public	cat_tipocredito	tipocredito_id	smallint	procrea
public	cat_tipo_productos	cat_tipo_productos_msj_id	integer	procrea
public	cat_tipos_calculo	cat_tipo_calculo_id	integer	procrea
public	cat_tipos_comision	id	integer	procrea
public	cat_tipos_contratos	cat_tipo_contrato_id	integer	procrea
public	cat_tipos_corte	id	bigint	procrea
public	cat_tipos_mensajes	id	integer	procrea
public	cat_tipos_productos_ahorro	id	integer	procrea
public	cat_tipos_sucursal	id	integer	procrea
public	cat_ubicacion_negocio_pronafim	ubicacion_negocio_id	integer	procrea
public	cat_unidades	id	integer	procrea
public	cat_valores_corte	id	bigint	procrea
public	cat_variables_aut	id	integer	procrea
public	cat_verificacion_cumplimiento	id	integer	procrea
public	cat_vivienda	vivienda_id	smallint	procrea
public	cat_zonas	cat_zona_id	smallint	procrea
public	cds_prod_causas	cds_prod_causa_id	smallint	procrea
public	cds_productos	cds_producto_id	smallint	procrea
public	cds_registro	cds_folio	character varying	procrea
public	ce_credito	control	character varying	procrea
public	cedula_eval	control	character varying	procrea
public	cedula_insptel	control	character varying	procrea
public	cedula_insptel_garantias	cedula_insptel_garantias_id	integer	procrea
public	cedulas_compromisos	cedula_compromiso_id	integer	procrea
public	cedulas_compromisos_det	cedula_compromiso_det_id	integer	procrea
public	centenas	num	smallint	procrea
public	cheques	cheques_id	integer	procrea
public	cheques_gastos	cheques_gastos_id	bigint	procrea
public	ci_comentarios	ci_comentarios_id	integer	procrea
public	cierre_diario	cierre_diario_id	bigint	procrea
public	cierre_mes	cierre_mes_id	integer	procrea
public	ci_operaciones	operacion_id	integer	procrea
public	circulo_accionistas_avales	circulo_accionistas_avales_id	integer	procrea
public	circulo_bitacora	circulo_id	integer	procrea
public	circulo_califica	circulo_califica_id	integer	procrea
public	circulo_calificaciones	circulo_calificaciones_id	integer	procrea
public	circulo_cat_frec_pagos	valor	character varying	procrea
public	circulo_cat_tipo_resp	valor	character varying	procrea
public	circulo_comercial	circulo_comercial_id	integer	procrea
public	circulo_consultas_auditoria	folio_consulta_circulo	integer	procrea
public	circulo_consultas_efectuadas	circulo_consultas_efectuadas_id	integer	procrea
public	circulo_cuentas	circulo_cuentas_id	integer	procrea
public	circulo_datos_generales	circulo_datos_generales_id	integer	procrea
public	circulo_declarativa	circulo_declarativa_id	integer	procrea
public	circulo_domicilios	circulo_domicilios_id	integer	procrea
public	circulo_empleos	circulo_empleos_id	integer	procrea
public	circulo_envios	circulo_envios_id	integer	procrea
public	circulo_errores	circulo_errores_id	integer	procrea
public	circulo_escribe	circulo_escribe_id	integer	procrea
public	circulo_escribe_errores	circulo_escribe_errores_id	integer	procrea
public	circulo_hawk	circulo_hawk_id	integer	procrea
public	circulo_hawk_hr	circulo_hawk_id	integer	procrea
public	circulo_historia	circulo_historia_id	integer	procrea
public	circulo_pagos	factura_id	integer	procrea
public	circulo_personas	circulo_personas_id	integer	procrea
public	circulo_saldos	circulo_saldos_id	integer	procrea
public	circulo_scoring	id	bigint	procrea
public	clabe_standar	clabe	character varying	procrea
public	clas_gasto	clas_gasto_id	integer	procrea
public	cliente_de_servicio_masivo	id	integer	procrea
public	clientes	rfc	character varying	procrea
public	cnbv_auditoria_actividades	actividad_id	integer	procrea
public	cnbv_auditoria_actividades_ejec	cnbv_auditoria_actividades_ejec	integer	procrea
public	cnbv_auditoria_actividades_eventos	actividad_evento_id	integer	procrea
public	cnbv_auditoria_puesto_app	id_auditoria_puestos_cnbv	integer	procrea
public	cnbv_auditoria_puestos	id	integer	procrea
public	cnbv_cartera	cnbv_cartera_id	bigint	procrea
public	cnbv_cartera_pagos	cnbv_cartera_pagos_id	bigint	procrea
public	cnbv_comentarios	comentarios_cnbv_id	integer	procrea
public	cnbv_operaciones	operacion_id	bigint	procrea
public	cnbv_pld	id	integer	procrea
public	cobranza	no_cobranza	integer	procrea
public	cobranza_persona	id	integer	procrea
public	cobro_servicio	sec_cob	bigint	procrea
public	codigos_2fa	id_codigo	bigint	procrea
public	codigos_2fa_historial	id_codigo	bigint	procrea
public	cof_activos_asignado	cof_activos_asignado_id	integer	procrea
public	cof_ahorro_contrato	ahorro_contrato_id	integer	procrea
public	cof_aplicacion_pagos	cof_aplicacion_pagos_id	integer	procrea
public	cof_bitacora_asigna_saldo	cof_bitacora_asigna_saldo_id	numeric	procrea
public	cof_bitacora_caja	id	integer	procrea
public	cof_bitacora_conciliar	id	integer	procrea
public	cof_bitacoras	id	integer	procrea
public	cof_cargos_por_aplicar	cof_cargos_por_aplicar_id	integer	procrea
public	cof_cat_comisiones	id	bigint	procrea
public	cof_categorias_establecimientos	cof_categoria_establecimiento_id	integer	procrea
public	cof_cat_iva_movimiento	id	integer	procrea
public	cof_comisiones_empresas_periodo	id	integer	procrea
public	cof_comisiones_empresas_tabuladores	id	bigint	procrea
public	cof_comisiones_empresas_valores	id	integer	procrea
public	cof_comisiones_historico	cof_comisiones_historico	integer	procrea
public	cof_contrato_paquetes	id_contrato_paquete	integer	procrea
public	cof_contratos	cof_contrato_id	numeric	procrea
public	cof_contratos_auditoria_bloqeo	cof_contratos_auditoria_bloqeo_id	integer	procrea
public	cof_creditos_comisiones	cof_credito_comision_id	integer	procrea
public	cof_cuentas_terceros	cof_cuenta_tercero_id	integer	procrea
public	cof_desde_hasta	id	integer	procrea
public	cof_directorios	cof_directorio_id	bigint	procrea
public	cof_establecimientos	cof_establecimiento_id	numeric	procrea
public	cof_establecimientos_colonias	cof_establecimiento_colonia_id	numeric	procrea
public	cof_establecimientos_contrato	cof_establecimiento_contrato_id	numeric	procrea
public	cof_establecimientos_cuentas	cof_establecimiento_cuenta_id	numeric	procrea
public	cof_establecimientos_estatus	cof_establecimientos_estatus	integer	procrea
public	cof_hist_limites_credito	cof_hist_limites_credito_id	numeric	procrea
public	cof_hist_saldos	cof_hist_saldo_id	integer	procrea
public	cof_isr	cof_isr_id	integer	procrea
public	cof_liquidaciones	cof_liquidacion_id	integer	procrea
public	cof_log	id	integer	procrea
public	cof_log_boveda	id	integer	procrea
public	cof_log_recargamax	id	integer	procrea
public	cof_metas	cof_meta_id	integer	procrea
public	cof_metas_detalles	cof_metas_detalles_id	integer	procrea
public	cof_movimiento_autoriza	id	integer	procrea
public	cof_movimientos	cof_movimiento_id	integer	procrea
public	cof_movimientos_caja	movimiento_id	integer	procrea
public	cof_movimientosxaplicar	cof_movimientoxaplicar_id	integer	procrea
public	cof_operaciones_contratadas	id	integer	procrea
public	cof_paquetes_comisiones	id	integer	procrea
public	cof_productos_metas	cof_productos_metas_id	integer	procrea
public	cof_prospectos	cof_prospecto_id	integer	procrea
public	cof_rangos_comision	id	integer	procrea
public	cof_tab_tran_op	id	integer	procrea
public	cof_tab_tran_param	id	integer	procrea
public	cof_tabulador_credito	id	integer	procrea
public	cof_tabulador_paquete	id	integer	procrea
public	cof_tarjetas	cof_tarjeta_id	numeric	procrea
public	cof_testigos_sucursal	cof_testigos_sucursal_id	integer	procrea
public	cof_tipo_acceso	cof_tipo_acceso_id	integer	procrea
public	cof_tran_det_diario	id	integer	procrea
public	cof_tran_det_diario_desglosado	id	integer	procrea
public	cof_transaccion	id	integer	procrea
public	cof_ws_acceso	acceso_id	integer	procrea
public	cof_ws_bitacora	id	integer	procrea
public	cof_ws_establecimientos	id	integer	procrea
public	cof_ws_login	usuario_id	integer	procrea
public	colonia	clave	smallint	procrea
public	colonia_interm	clave	smallint	procrea
public	comisiones_admin_ahorro_saldo	id	integer	procrea
public	comisiones_admin_bolsa_incentivos	id	integer	procrea
public	comisiones_admin_cumplimiento_monto	id	integer	procrea
public	comisiones_admin_cumplimiento_ope	id	integer	procrea
public	comisiones_admin_distribucion_abcdef	id	integer	procrea
public	comisiones_admin_factor_abcdef	id	integer	procrea
public	comisiones_admin_meta_abcdef	id	integer	procrea
public	comisiones_admin_plan_regula	id	integer	procrea
public	comisiones_admin_renovaciones	id	integer	procrea
public	comisiones_admin_rotacion_rh	id	integer	procrea
public	comisiones_admin_tasa_repago	id	integer	procrea
public	comisiones_ahorro_saldo	id	integer	procrea
public	comisiones_bolsa_incentivos	id	integer	procrea
public	comisiones_cartera_monto	id	integer	procrea
public	comisiones_cartera_ope	id	integer	procrea
public	comisiones_cartera_vigente	id	integer	procrea
public	comisiones_categorias_sucursales	id	integer	procrea
public	comisiones_cumplimiento_monto	id	integer	procrea
public	comisiones_cumplimiento_monto_capacitacion	id	integer	procrea
public	comisiones_cumplimiento_ope	id	integer	procrea
public	comisiones_cumplimiento_ope_capacitacion	id	integer	procrea
public	comisiones_factor_abcde	id	integer	procrea
public	comisiones_factor_prepago	id	integer	procrea
public	comisiones_gestores	id	integer	procrea
public	comisiones_gestores_detalles	id	integer	procrea
public	comisiones_gestores_externos	comisiones_gestores_externos_id	bigint	procrea
public	comisiones_gestores_meta	id	integer	procrea
public	comisiones_gestores_porcentajes	id	integer	procrea
public	comisiones_gestores_tabuladores	id	integer	procrea
public	comisiones_plan_regula_recupera	id	integer	procrea
public	comisiones_renovaciones	id	integer	procrea
public	comisiones_sucursales_categorias	id	integer	procrea
public	comisiones_sucursales_plantilla	id	integer	procrea
public	comisiones_sucursales_puestos_incentivos	id	integer	procrea
public	comisiones_sueldos_puestos_categorias	id	integer	procrea
public	comision_grales	sec	bigint	procrea
public	comision_instr_conf	id	bigint	procrea
public	comision_param	sec	bigint	procrea
public	comites	comite_id	integer	procrea
public	conceptos	clave	smallint	procrea
public	conceptos_creditos	id	integer	procrea
public	conceptos_creditos_historico	id	integer	procrea
public	conceptos_creditos_liquidados	id	integer	procrea
public	conceptos_facturacion	concepto_facturacion_id	integer	procrea
public	conceptos_inversion	concepto_id	integer	procrea
public	conceptos_productos	id	integer	procrea
public	conceptos_regiones	id	integer	procrea
public	conceptos_solicitantes	id	integer	procrea
public	conceptos_solicitudes	id	integer	procrea
public	conciliaciones	id_deposito	numeric	procrea
public	concomapertura	id	integer	procrea
public	condiciones_nuevos_creditos	id	integer	procrea
public	conf_amort_calif	id	integer	procrea
public	conf_bitacora_trasp	id	bigint	procrea
public	conf_cat_trasp_act	id	integer	procrea
public	configuracion_convenio	id	bigint	procrea
public	configuracion_empresa	id	integer	procrea
public	conf_trasp_act	id	integer	procrea
public	conf_trasp_db	id	integer	procrea
public	conf_trasp_hist	id	integer	procrea
public	conf_trasp_hist_prog	id	bigint	procrea
public	conf_trasp_tablas	id	integer	procrea
public	con_grupo_valores	grupo_valor_id	numeric	procrea
public	consultas_circulo	folioconsulta	bigint	procrea
public	consultas_solicitante	id	integer	procrea
public	contable_conciliacion	contable_conciliacion_id	integer	procrea
public	contactanos_datos	id	bigint	procrea
public	contencion_detalles	id	integer	procrea
public	contencion_etapas	id	integer	procrea
public	contencion_expirados	contencion_expirados_id	integer	procrea
public	contencion_reportes	id	integer	procrea
public	contencion_seguimientos	id	integer	procrea
public	cont_oficial	cont_oficial_id	integer	procrea
public	cont_pro	cont_pro_id	integer	procrea
public	contrato	control	character varying	procrea
public	contrato_folios_recibo_focir	contrato_folios_recibo_focir_id	integer	procrea
public	contrato_internet	id	integer	procrea
public	contratos	contratos_id	integer	procrea
public	contrato_seguro	no_certificado	integer	procrea
public	contrato_subsidio	contrato_subsidio_id	integer	procrea
public	control_cartas_masiva	id	bigint	procrea
public	control_mensaje	control_mensaje_id	integer	procrea
public	control_verificacion_cumplimiento	id	integer	procrea
public	con_valores	valor_id	numeric	procrea
public	convenio	id_convenio	integer	procrea
public	convenio_liquidacion	control	character varying	procrea
public	convenio_liquidacion_eliminado	id	bigint	procrea
public	convenio_pagares	id	bigint	procrea
public	convenio_pagares_eliminado	id	bigint	procrea
public	convenios_empresas	id_convenio	bigint	procrea
public	convenios_proveedores	id_convenio	bigint	procrea
public	coordinaciones	coordinacion_id	smallint	procrea
public	copia_tmp_cobranza_reest	copia_tmp_cobranza_reest_id	bigint	procrea
public	correo_empleado	id	integer	procrea
public	correos_verificacion_dom	id	integer	procrea
public	correos_verificacion_dom_historico	id	integer	procrea
public	corte_transferencias_tratamientos	corte_transferencias_tratamientos_id	integer	procrea
public	cr_bd_buro_omisiones	id	integer	procrea
public	cr_bitacora	id	bigint	procrea
public	cr_bitacora_diversificacion	id	bigint	procrea
public	cr_buro_bd_exclusion	id	integer	procrea
public	crconfig_conceptos_conv	id	bigint	procrea
public	crconf_puestos	id	integer	procrea
public	cr_contrato_reac	id	bigint	procrea
public	cr_contrato_reac_historico	id	bigint	procrea
public	crcredito_buro_excepciones	id	integer	procrea
public	cr_creditos_siiof	control_global	character varying	procrea
public	cr_creditos_siiof	control_interno	character varying	procrea
public	crdatos_calculo_interes	id	bigint	procrea
public	credito	control	character varying	procrea
public	credito_eliminado	credito_eliminado_id	integer	procrea
public	credito_expediente	id	integer	procrea
public	credito_reest	id_reest_s	bigint	procrea
public	creditos_expediente	id	integer	procrea
public	creditos_ventanilla_eliminados	id	integer	procrea
public	crhistorico_proc_pagos	id	bigint	procrea
public	cr_permisos_var_puestos	id	bigint	procrea
public	cr_permisos_var_rangos	id	bigint	procrea
public	cr_previo_convenioliquidacion	id	bigint	procrea
public	cr_previo_conveniopagares	id	bigint	procrea
public	crproc_pagos	id	bigint	procrea
public	crprog_benef	id	bigint	procrea
public	crprogramas_cli_esp	id	bigint	procrea
public	crprogramas_visibles	id	bigint	procrea
public	crrequisitos_cartera	id	integer	procrea
public	crrequisitos_credito	id	bigint	procrea
public	crrequisitos_credito_historico	id	bigint	procrea
public	crsimulacion_programa	id	bigint	procrea
public	crtipos_oper	id	integer	procrea
public	ctas_contables	ctas_contables_id	integer	procrea
public	cuentas_admon_producto	id	integer	procrea
public	cuentas_cnbv	cuenta_id	character	procrea
public	cuentas_cnbv_mapeo	cuenta_mapeo_id	integer	procrea
public	cuentas_cnbv_saldos	cuentas_cnbv_saldos_id	integer	procrea
public	cuentas_cnbv_tmp	cuentas_cnbv_tmp_id	integer	procrea
public	cuentas_contables_producto	id	bigint	procrea
public	cuentas_externas_sofipos	id	integer	procrea
public	cuentas_poliza_diaria	id	integer	procrea
public	cuentas_tipo_movto_producto	id	integer	procrea
public	cuestionario_preguntas	id	integer	procrea
public	cuestionario_preguntas_historico	id	integer	procrea
public	cuestionario_respuestas	id	integer	procrea
public	cuestionario_respuestas_historico	id	integer	procrea
public	cuotas	cuotas_id	integer	procrea
public	cuotas_minimas	cuotas_minimas_det_id	integer	procrea
public	cuotas_minimas_det	cuotas_minimas_det_id	integer	procrea
public	cursos	cursos_id	integer	procrea
public	datos_adicionales_credito	id	integer	procrea
public	datos_adicionales_sms	id	integer	procrea
public	datos_adicionales_solicitud	id	integer	procrea
public	datos_credito	control	character varying	procrea
public	datos_ini_simula_trat	id	integer	procrea
public	dec	num	smallint	procrea
public	decenas	num	smallint	procrea
public	denominaciones	denominacion_id	smallint	procrea
public	departamento	departamento_id	integer	procrea
public	departamento_usuarios_autorizados	departamento_usuarios_autorizados_id	integer	procrea
public	dependientes_economicos	id_dependiente	integer	procrea
public	depositos_bolson	id	integer	procrea
public	depositos_comisionista	depositos_comisionista_id	integer	procrea
public	depositos_contrato	depositos_contrato_id	integer	procrea
public	descripcion_calificaciones	id_calificacion	smallint	procrea
public	descrip_reservas	id_descrip_res	integer	procrea
public	descuento	descuento	smallint	procrea
public	descuentos	descuentos_id	integer	procrea
public	desgloce	sec	bigint	procrea
public	destino	clave	smallint	procrea
public	destinos_finrural	des_finrural_id	integer	procrea
public	detalle_circulo_scoring	id	integer	procrea
public	detalle_recargamax	id	integer	procrea
public	detalle_reestructuras	id	bigint	procrea
public	deudores	deudor_id	integer	procrea
public	devolucion_bancos	devolucion_banco_id	integer	procrea
public	dfestivo	dfestivo_id	integer	procrea
public	dfestivo_rtratamiento	dfestivo_id	integer	procrea
public	dias_vencido	dias_vencido_id	integer	procrea
public	dias_vencido_qna_comisiones	dias_vencido_qna_comisiones_id	integer	procrea
public	dias_vencido_temp	identificador	integer	procrea
public	directorio_telefonico	id_directorio_telefonico	integer	procrea
public	distribucion_puestos	distribucion_puestos_id	integer	procrea
public	division	division_id	integer	procrea
public	doctos_digitalizado	doctos_digitalizado_id	integer	procrea
public	doctos_producto	doctos_producto_id	integer	procrea
public	doctos_solicitud_impresos	id	integer	procrea
public	dual	dual_id	integer	procrea
public	ea2_an_fin	id_solicitud	integer	procrea
public	ea2_crediticio	id_solicitud	integer	procrea
public	ea2_cualit	id_solicitud	integer	procrea
public	ea2_pfinan	id_ea2pfinan	integer	procrea
public	ea_an_fin	id_solicitud	integer	procrea
public	ea_ingresos	id_solicitud	integer	procrea
public	ea_justificacion	id_solicitud	integer	procrea
public	ea_mercado	id_solicitud	integer	procrea
public	ea_pfinan	id_eepfinan	integer	procrea
public	edocivil	clave	character varying	procrea
public	edocuenta_ahorro_archivos	id	integer	procrea
public	edocuenta_amortizaciones	id	integer	procrea
public	edocuenta_comisiones	id	integer	procrea
public	edocuenta_condusef	id	integer	procrea
public	edocuenta_credito	id	integer	procrea
public	edocuenta_credito_archivos	id	integer	procrea
public	edocuenta_datos	id	integer	procrea
public	edocuenta_pagares	id	integer	procrea
public	edocuenta_pagos	id	integer	procrea
public	edocuenta_pagos_detalles	id	integer	procrea
public	edocuenta_pagos_total	id	integer	procrea
public	edocuenta_resumen	id	integer	procrea
public	edocuenta_total_liquidar	id	integer	procrea
public	edocuenta_total_pagar	id	integer	procrea
public	edocuenta_vencimientos	id	integer	procrea
public	edo_resultados_columnas	columna_id	integer	procrea
public	edo_resultados_detalle	detalle_id	integer	procrea
public	ee_comp_vent	id_solicitud	integer	procrea
public	ee_negocio	id_solicitud	integer	procrea
public	empleado	num_empleado	integer	procrea
public	empleado_agente	empleado_agente_id	integer	procrea
public	empleado_encuesta_salida	id	integer	procrea
public	empleado_parientes	empleado_parientes_id	integer	procrea
public	empleado_puestos_categoria	id	integer	procrea
public	empleado_seguimiento	id	integer	procrea
public	empleado_sueldos	empleado_sueldo_id	integer	procrea
public	empresa_cuentas	id	integer	procrea
public	empresa_depositos	empresa_deposito_id	bigint	procrea
public	empresa_generacion	empresa_generacion_id	bigint	procrea
public	empresas	empresas_id	integer	procrea
public	encargado_zona_extra	id	integer	procrea
public	encargado_zon_prin	id	integer	procrea
public	entrada_salida	entrada_salida_id	integer	procrea
public	envio_mensajes	id	bigint	procrea
public	envio_mensajes_historico	id	bigint	procrea
public	errores	errores_id	integer	procrea
public	esquema_comision	id	integer	procrea
public	esquemas	esquema_id	smallint	procrea
public	esquemas_garantias	esquemas_garantias_id	integer	procrea
public	estado	estado_id	integer	procrea
public	estatal	clave	smallint	procrea
public	estatus_cuenta_simplificada	id	integer	procrea
public	estatus_deposito	id	integer	procrea
public	estatus_tipo_productos	cat_estatus_tipo_producto_id	integer	procrea
public	estimacion_comercial	id	integer	procrea
public	estimacion_consumo	id	integer	procrea
public	estimulo	clave	character varying	procrea
public	estratos	estratos_id	integer	procrea
public	etapa_form_seg	id	integer	procrea
public	etapa_per_notif	id	integer	procrea
public	etapa_ran_seg	id	integer	procrea
public	etapas_botones	id_boton	bigint	procrea
public	etapa_seg_per_rango_notif	id	integer	procrea
public	etapa_seg_prod	id	integer	procrea
public	etapa_seg_prog	id	integer	procrea
public	etapa_seg_rango_notif	id	integer	procrea
public	etapa_sig_mensaje	id	integer	procrea
public	etapas_procesales	etapas_procesales_id	integer	procrea
public	etapas_rangos_herramienta_notifica_seg	id	integer	procrea
public	etapas_rangos_productos	id	integer	procrea
public	etapas_rangos_realiza_aviso_seg	id	integer	procrea
public	etapas_rangos_seg	id	integer	procrea
public	etapas_seg	id	integer	procrea
public	etapas_seguimiento	etapa_id	integer	procrea
public	evaluacion_analisis_riesgo	solicitud_id	bigint	procrea
public	evaluacion_balancegeneral	balancegeneral_id	bigint	procrea
public	evaluacion_conceptos	evaluacion_concepto_id	integer	procrea
public	evaluacion_edoresultados	edoresultado_id	bigint	procrea
public	evaluacion_edoresultados_variables	evaluacion_edoresultados_variables_id	integer	procrea
public	evaluacion_nivelriesgo	evaluacion_nivelriesgo_id	integer	procrea
public	evaluacion_pagares	sec	bigint	procrea
public	evaluacion_parametros	evaluacion_parametro_id	integer	procrea
public	evaluacion_ponderaciones	ponderacion_id	integer	procrea
public	evaluacion_ponderaciones_det	ponderacion_det_id	integer	procrea
public	evaluacion_realizada	evaluacion_realizada_id	integer	procrea
public	evaluacion_recursos_credito	recurso_id	integer	procrea
public	evaluacion_recursos_solicitante	recurso_id	integer	procrea
public	evaluacion_solicitudes	evaluacion_solicitud_id	integer	procrea
public	evaluacion_variables	evaluacion_variables_id	integer	procrea
public	examen_asignado	usuario_id	smallint	procrea
public	examen_asignado	fecha_asignacion	date	procrea
public	pagos	sec	bigint	procrea
public	examen_asignado	num_empleado	integer	procrea
public	examen_asignado	id_examen	smallint	procrea
public	examen_realizado	examen_realizado_id	bigint	procrea
public	examen_realizado_checkbox	examen_realizado_checkbox_id	integer	procrea
public	exclusion_notificaciones	id	integer	procrea
public	expediente	expediente_id	integer	procrea
public	expediente_digital	num_empleado	integer	procrea
public	factura	folio	character varying	procrea
public	facturas	factura_id	integer	procrea
public	facturas_detalles	factura_detalle_id	integer	procrea
public	factura_telefonia	factura_telefonia_id	integer	procrea
public	factura_telefonia_detalles	factura_telefonia_detalles_id	integer	procrea
public	fallido	fallido_id	integer	procrea
public	fases	fase_id	integer	procrea
public	fases_responsable_suc	id	integer	procrea
public	fases_usuarios	fase_usuarios_id	integer	procrea
public	fases_usuarios_autorizaciones	fase_usu_aut_id	integer	procrea
public	fid_asociados	asociado_id	integer	procrea
public	fid_bitacoras	bitacora_id	integer	procrea
public	fid_bit_autoriza	bit_autoriza_id	integer	procrea
public	fid_bit_beneficiarios	bit_beneficiario_id	integer	procrea
public	fid_contratos	contrato_id	integer	procrea
public	fid_cortes	corte_id	integer	procrea
public	fid_costos_admon	costo_admon_id	integer	procrea
public	fid_depositos_fideicomisos	deposito_id	integer	procrea
public	fid_desc_movimientos	desc_movimiento_id	integer	procrea
public	fid_edoscuenta	edocuenta_id	integer	procrea
public	fideicomisos	control	character varying	procrea
public	fid_lista_doctos	lista_docto_id	integer	procrea
public	fid_movimientos	movimiento_id	integer	procrea
public	fid_rangos_rendimiento	rango_rendimiento_id	integer	procrea
public	fid_rendimientos	rendimiento_id	integer	procrea
public	fid_rendimientos_contratos	rendimiento_contrato_id	integer	procrea
public	fid_rendimientos_tasa	rendimiento_tasa_id	integer	procrea
public	fid_retenciones_apertura	retencion_apertura_id	integer	procrea
public	fid_retenciones_apertura_contrato	retencion_apertura_contrato_id	integer	procrea
public	fid_retenciones_corte	retencion_corte_id	integer	procrea
public	fid_retenciones_corte_contrato	retencion_corte_contrato_id	integer	procrea
public	fid_saldos	saldo_id	integer	procrea
public	fid_solicitudes_aplicaciones	solicitud_aplicacion_id	integer	procrea
public	fid_solicitudes_aplicaciones_detalles	solicitud_aplicacion_detalle_id	bigint	procrea
public	fid_temporal	id	integer	procrea
public	fid_tipos_auditoria	tipo_auditoria_id	integer	procrea
public	fid_tipos_movimientos	tipo_movimiento_id	integer	procrea
public	finiquito_cancelado	finiquito_cancelado_id	integer	procrea
public	finiquito_fdo_reserva	id	integer	procrea
public	firmas_cedula_dictaminacion	firmas_cedula_dictaminacion_id	integer	procrea
public	folios_poliza_reservados	id	integer	procrea
public	formas_pagos	forma_pago_id	integer	procrea
public	formas_supervision	id	integer	procrea
public	formas_supervision_detalle	id	integer	procrea
public	form_seguimiento	form_seguimiento_id	integer	procrea
public	fuente_activa	fuente_activa_id	integer	procrea
public	fuentes	clave	character varying	procrea
public	fuentes_division	fuentes_division_id	smallint	procrea
public	funciones	funcion_id	integer	procrea
public	garante	control	character varying	procrea
public	garantesc	garante_id	smallint	procrea
public	garantias	control	character varying	procrea
public	gastos_impuesto	gastos_impuesto_id	numeric	procrea
public	generales	clave	character varying	procrea
public	generales_aportaciones	generales_aportaciones_id	integer	procrea
public	generales_gastos	generales_gastos_id	integer	procrea
public	generales_productos	generales_productos_id	integer	procrea
public	generales_r	clave	character varying	procrea
public	generales_resp	clave	character varying	procrea
public	gestores_verificacion_domiciliaria	id	integer	procrea
public	giros	clave	smallint	procrea
public	giros_covid	id	integer	procrea
public	giros_finrural	giros_finrural_id	integer	procrea
public	grado_prelacion	id	integer	procrea
public	grupo_reportes	grupo_reporte_id	integer	procrea
public	grupo_reportes_det	grupo_reportes_det_id	integer	procrea
public	grupo_riesgo	id	integer	procrea
public	grupo_riesgo_detalle	id	integer	procrea
public	grupos	numero	character varying	procrea
public	grupos_detalles	grupo_detalle_id	bigint	procrea
public	grupos_integrantes	grupo_integrante_id	bigint	procrea
public	herramienta_aviso_seg	id	integer	procrea
public	herramienta_notifica_seg	id	integer	procrea
public	herramientas_cobranza	id	integer	procrea
public	hijos	hijos_id	integer	procrea
public	historial_aviso_privacidad	id	integer	procrea
public	historico_aportacion_inicial	historico_aportacion_inicial_id	integer	procrea
public	historico_comites	historico_comite_id	integer	procrea
public	historico_domicilios	historico_domicilios_id	integer	procrea
public	historico_plantilla_sucursales	id	integer	procrea
public	importacion	importacion_s	bigint	procrea
public	importacion_compensado	id	integer	procrea
public	importacion_correos	importacion_correo_id	bigint	procrea
public	importacion_pagos	sec	bigint	procrea
public	importacion_pagos_cargos	importacion_pagos_cargos_id	integer	procrea
public	importacion_pagos_detalle	sec	bigint	procrea
public	importacion_pagos_ref	importacion_pagos_ref_id	integer	procrea
public	impuestos	impuesto_id	integer	procrea
public	impuestos_det	impuesto_det_id	integer	procrea
public	incentivos_colectivos	incentivo_colectivo_id	integer	procrea
public	incentivos_colectivos_det	inc_colectivo_det_id	integer	procrea
public	incidencias	incidencias_id	integer	procrea
public	indicadores	indicador_id	integer	procrea
public	inflacion	id	integer	procrea
public	influencers	id	integer	procrea
public	info_ahorro_garantia	id_ahorro_garantia	integer	procrea
public	informacion_movil	id	integer	procrea
public	ing_gto_solicitud	sec	integer	procrea
public	insti_saldos	cinsinstit	smallint	procrea
public	insti_saldos	fecha	date	procrea
public	integracion_amortizacion	integracion_amortizacion_id	integer	procrea
public	integracion_credito	integracion_credito_id	integer	procrea
public	integrantes_comites	integrante_comite_id	integer	procrea
public	interes	tasa	smallint	procrea
public	interes	anio	smallint	procrea
public	inversiones_expediente	id	integer	procrea
public	iso8583_log	id	integer	procrea
public	jucios_embargos	jucio_embargo_id	integer	procrea
public	juicios	juicio_id	bigint	procrea
public	juicios_cuatrimestre	juicios_cuatrimestre_id	bigint	procrea
public	juicios_seguimientos	juicio_seguimiento_id	bigint	procrea
public	juicios_solicitantes	juicio_solicitante_id	bigint	procrea
public	juzgado	id	integer	procrea
public	lavado_archivos	id	integer	procrea
public	lavado_datos	id	integer	procrea
public	lavado_reglas	id	integer	procrea
public	lavado_reglas_detalle	id	integer	procrea
public	layout	layout_id	numeric	procrea
public	layout_estructura	layout_estructura_id	numeric	procrea
public	layout_procesos	layout_proceso_id	numeric	procrea
public	layout_procesos_cargas	layout_proceso_id	numeric	procrea
public	layout_procesos_cargas	no_linea	numeric	procrea
public	liberar_producto	liberar_producto_id	integer	procrea
public	linea_cr	linea_cred	character varying	procrea
public	liq_garhip	id	bigint	procrea
public	lista_correos_rh	id	integer	procrea
public	lista_doctos	lista_doctos_id	integer	procrea
public	lista_doctos_solicitud	lista_doctos_solicitud_id	integer	procrea
public	localidades	clave	bigint	procrea
public	localidades_bancomer	id	integer	procrea
public	lote	lote_id	integer	procrea
public	marca	marca_id	integer	procrea
public	marca_cred_recup	id	bigint	procrea
public	mensaje_celular_historico	mensaje_celular_historico_id	integer	procrea
public	mensajes	mensaje_id	integer	procrea
public	mensajes_mule	mensaje_id	integer	procrea
public	menu_funciones	menu_funciones_id	integer	procrea
public	menus	menu_id	smallint	procrea
public	ministra	ministra_id	integer	procrea
public	ministraciones_cero	id	integer	procrea
public	minuta_contencion	minuta_contencion_id	integer	procrea
public	minuta_funcionarios	minuta_mora_funcionario_id	integer	procrea
public	minuta_gestores_recuperacion	minuta_gestores_recuperacion_id	integer	procrea
public	minuta_mora	minuta_mora_id	integer	procrea
public	minuta_mora_pagares	id	integer	procrea
public	minuta_pagos	minuta_pagos_id	integer	procrea
public	minuta_pagos_contrato	minuta_pagos_contrato_id	integer	procrea
public	minuta_seguimiento	id	integer	procrea
public	modulos	id_modulo	smallint	procrea
public	moneda	clave	smallint	procrea
public	monedas_valores	moneda_valor_id	bigint	procrea
public	motivo_cambio_nip	id	integer	procrea
public	motivo_reasignacion	motivo_reasignacion_id	integer	procrea
public	motivo_rechazo_empleado	id	integer	procrea
public	movimientos_aportaciones	movimientos_aportaciones_id	integer	procrea
public	movimientos_aportaciones_pend	movimientos_aportaciones_pend_id	integer	procrea
public	movimientos_caja	movimiento_id	integer	procrea
public	movimientos_caja_adicional	id	integer	procrea
public	movimientos_caja_det	movimientos_caja_det_id	integer	procrea
public	movimientos_caja_respaldo	movimiento_id	integer	procrea
public	mto_seguimiento	id_mto	smallint	procrea
public	nacionalidades	clave	smallint	procrea
public	notif_encargado_extra	id	integer	procrea
public	notifica_seg	id	integer	procrea
public	obligaciones	obligacion_id	integer	procrea
public	obligaciones_actividades	obligacion_actividad_id	integer	procrea
public	obligaciones_cliente_act	obligacion_cliente_act_id	integer	procrea
public	obligaciones_clientes	obligacion_cliente_id	integer	procrea
public	ocupaciones	clave	smallint	procrea
public	ofertas	id_oferta	numeric	procrea
public	oficiales_colonias	sec	bigint	procrea
public	ofi_cred	numero	smallint	procrea
public	omision_fr	omision_fr_id	integer	procrea
public	operaciones_vigentes	operaciones_vigente_id	integer	procrea
public	operaciones_vigentes_det	oper_vigente_det_id	integer	procrea
public	otros_expediente	id	integer	procrea
public	padron_log	id	integer	procrea
public	pagares	no_pagares	integer	procrea
public	pagares_calc	no_pagares	integer	procrea
public	pagares_reest	pagares_reest_id	integer	procrea
public	pagcomapertura	id	integer	procrea
public	pagina_campos_validaciones	id	integer	procrea
public	pago_comision	id	integer	procrea
public	pago_gpo	pago_gpo_id	integer	procrea
public	pagos_aportaciones	pagos_aportaciones_id	integer	procrea
public	pagos_aportaciones_pend_apl	pagos_aportaciones_pend_apl_id	integer	procrea
public	pagos_banco	pagos_banco_id	integer	procrea
public	pagos_calc	sec	bigint	procrea
public	pagos_dacion	pagos_dacion_id	integer	procrea
public	pagos_domiciliados	pago_domiciliado_id	integer	procrea
public	pagos_domiciliados_codigos	pago_domiciliado_codigo_id	integer	procrea
public	pagos_garantia_dacion	pagos_garantia_dacion_id	integer	procrea
public	pagos_gastos	pagos_gastos_id	bigint	procrea
public	pagos_gastos_det	pagos_gastos_det_id	bigint	procrea
public	pagos_gastos_det_impuestos	pagos_gastos_det_impuestos_id	bigint	procrea
public	pagos_gastos_det_prog	pagos_gastos_det_prog_id	bigint	procrea
public	pagos_pend_apl	sec	bigint	procrea
public	pagos_reest	pagos_reest_id	integer	procrea
public	paises	id	integer	procrea
public	paquetes	id_paquete	character varying	procrea
public	parametros_generales	id	bigint	procrea
public	participantes	participantes_id	integer	procrea
public	participantes_empleos	participante_empleo_id	integer	procrea
public	participantes_empleos_detalles	participante_empleo_detalle_id	integer	procrea
public	pasivo_fondeo_columnas	columna_id	integer	procrea
public	pasivo_fondeo_detalle	detalle_id	integer	procrea
public	pass_ant	pass_ant_id	integer	procrea
public	pedireubic	id	bigint	procrea
public	pena_conv_productos	pena_conv_productos_id	integer	procrea
public	pep	id	integer	procrea
public	perfiles	id_perfil	integer	procrea
public	perfiles_accesos	perfil_acceso_id	integer	procrea
public	perfiles_accesos_detalle	perfil_acceso_detalle_id	integer	procrea
public	perfiles_aplicaciones	perfiles_aplicaciones_id	integer	procrea
public	perfiles_autoriza_solicitud	perfiles_autoriza_solicitud_id	integer	procrea
public	perfiles_campos	id	integer	procrea
public	perfiles_gastos	perfil_id	integer	procrea
public	perfiles_productos	id	integer	procrea
public	perfiles_responsabilidades	id_perfil	integer	procrea
public	perfiles_valores	perfiles_valores_id	integer	procrea
public	periodicidad	dias	smallint	procrea
public	periodicidad_comisiones	id	integer	procrea
public	periodo_amort_continuas	id	integer	procrea
public	permisos	permisos_id	integer	procrea
public	permisos_rangos	id	integer	procrea
public	permisos_rangos_usuario	id	integer	procrea
public	personas_expediente	id	integer	procrea
public	pesolicitantedomicilio	id	bigint	procrea
public	pesolicitantedomiciliohistorico	historico_domicilios_id	integer	procrea
public	peticion	id	integer	procrea
public	petipodomicilio	id	integer	procrea
public	planes_recuperacion_cartera	planes_recuperacion_cartera_id	bigint	procrea
public	plazo_subsidio	plazo_subsidio_id	integer	procrea
public	pld_actividades	id	integer	procrea
public	pld_archivo	id	integer	procrea
public	pld_archivos	id	integer	procrea
public	pld_bitacora	id	integer	procrea
public	pld_bitacora_archivo	id	integer	procrea
public	pld_bitacora_carga	id	integer	procrea
public	pld_bitacora_coincidencias	id	integer	procrea
public	pld_bitacora_detalle	id	integer	procrea
public	pld_bitacora_generacion	id	integer	procrea
public	pld_bit_autoriza	id	integer	procrea
public	pld_clientes	id	integer	procrea
public	pld_colonias	id	integer	procrea
public	pld_creditos	id	integer	procrea
public	pld_datos	id	integer	procrea
public	pld_ejecutables	id	integer	procrea
public	pld_empleado_relaciones	id	integer	procrea
public	pld_empleado_relaciones	fecha_modificacion	timestamp without time zone	procrea
public	pld_empresas	id	integer	procrea
public	pld_estados	id	integer	procrea
public	pld_formas_pago	id	integer	procrea
public	pld_funciones	id	integer	procrea
public	pld_giros	id	integer	procrea
public	pld_listas_negras	id	integer	procrea
public	pld_localidades	id	integer	procrea
public	pld_log_carga	id	integer	procrea
public	pld_log_errores	id	integer	procrea
public	pld_menu_funciones	id	integer	procrea
public	pld_menus	id	integer	procrea
public	pld_monedas	id	integer	procrea
public	pld_moneda_valor	id	integer	procrea
public	pld_municipios	id	integer	procrea
public	pld_ocupaciones	id	integer	procrea
public	pld_pagares	id	integer	procrea
public	pld_pagos	id	integer	procrea
public	pld_paises	id	integer	procrea
public	pld_participantes	id	integer	procrea
public	pld_pep	id	integer	procrea
public	pld_periodicidades	dias	smallint	procrea
public	pld_productos	id	integer	procrea
public	pld_reglas	id	integer	procrea
public	pld_reglas_detalle	id	integer	procrea
public	pld_responsabilidades	id	integer	procrea
public	pld_sucursales	id	integer	procrea
public	pld_temporal_pagares	id	integer	procrea
public	pld_tipo_cambio_carga	id	integer	procrea
public	pld_usuarios	id	integer	procrea
public	pld_usuarios_responsabilidades	id	integer	procrea
public	polizac	folio	integer	procrea
public	polizac2	folio	integer	procrea
public	poliza_diaria_cartera	poliza_diaria_cartera_id	bigint	procrea
public	poliza_diaria_cartera_credito	poliza_diaria_cartera_id	bigint	procrea
public	polizas_detalles	poliza_detalle_id	numeric	procrea
public	polizas_interfaces	poliza_interfaz_id	numeric	procrea
public	porcentaje	porcentaje_id	integer	procrea
public	porcentaje_comi	porcentaje_comi_id	integer	procrea
public	praval_referencias	aval_referencias_id	integer	procrea
public	prcat_tipocred	id	bigint	procrea
public	prcomisiones	id	bigint	procrea
public	prcomisiones_ahorro	id	integer	procrea
public	preguntas	id_pregunta	smallint	procrea
public	preguntas_aspectos_cualitativos	id_pregunta	integer	procrea
public	prempleados_sucursal	id	integer	procrea
public	prestamo_detalle	prestamo_detalle_id	integer	procrea
public	prestamo_emp	folio_p	integer	procrea
public	prestamos	prestamos_id	integer	procrea
public	proceso	numero	smallint	procrea
public	produc_ciclos_nogaleros	id_produccion	integer	procrea
public	producto	producto_id	integer	procrea
public	producto_inventario	producto_inventario_id	integer	procrea
public	producto_precio_historico	producto_precio_historico	integer	procrea
public	productos_comision	sec	bigint	procrea
public	productos_metas_cartera	id	integer	procrea
public	prog_clientes_obligaciones	prog_cliente_obligacion_id	integer	procrea
public	prog_metas	prog_meta_id	integer	procrea
public	prog_metas_anuales	anio	numeric	procrea
public	prog_metas_anuales	region_id	numeric	procrea
public	prog_metas_anuales	producto_id	numeric	procrea
public	prog_metas_detalle	prog_meta_det_id	integer	procrea
public	prog_ministraciones	prog_ministra_id	integer	procrea
public	prog_ministra_detalle	prog_ministra_det_id	integer	procrea
public	prog_ministra_detalle_casos	prog_ministra_detalle_casos_id	integer	procrea
public	prog_ministra_detalle_contrato	prog_ministra_detalle_contrato_id	integer	procrea
public	prog_pagos	prog_pago_id	bigint	procrea
public	prog_pagos_detalle	prog_pago_det_id	bigint	procrea
public	programacion_calculo	programacion_calculo_id	integer	procrea
public	programa_clientes_redisposiciones	id	integer	procrea
public	programa_porc_quita	id	bigint	procrea
public	programas	id_programa	integer	procrea
public	programa_solicitante	id_programa_solicitante	integer	procrea
public	programa_solicitud	id_programa_solicitud	integer	procrea
public	programa_tipo_cliente	id	integer	procrea
public	promotores	id	smallint	procrea
public	promotores_colonias	sec	bigint	procrea
public	promotor_externo	clave	smallint	procrea
public	prorroga_division	prorroga_division_id	integer	procrea
public	prorroga_global	prorroga_global_id	integer	procrea
public	prospecto_renovacion	prospecto_renovacion_id	integer	procrea
public	prospectos	prospectos_id	integer	procrea
public	prospectos_captacion	id	integer	procrea
public	prospecto_simplificada	id	integer	procrea
public	prospecto_simplificada_datos	id	integer	procrea
public	prospecto_simplificada_firma	id	integer	procrea
public	prospecto_simplificada_validacion	id	integer	procrea
public	proveedor	proveedor_id	integer	procrea
public	proveedores	proveedor_id	integer	procrea
public	prov_tipos_gastos	prov_tipos_gastos_id	integer	procrea
public	proy_cuota	proy_cuota_id	integer	procrea
public	prrequisitos	id	bigint	procrea
public	prrequisitos_estados	id	integer	procrea
public	prrequisitos_estatus	id	integer	procrea
public	prrequisitos_tipos	id	integer	procrea
public	prtipoconsultas	id	bigint	procrea
public	pubitacora	pubitacora_id	integer	procrea
public	pucat_beneficios	id	bigint	procrea
public	puestos	id	character	procrea
public	puestos_categorias	id	integer	procrea
public	ramas_inversion	rama_id	integer	procrea
public	rango_cartera_vencidas_producto	sec	bigint	procrea
public	rango_cartera_vencidas_producto_vivienda	sec	bigint	procrea
public	rangos_dias	id	integer	procrea
public	rangos_ingresos	rango_ingreso_id	integer	procrea
public	rangos_seguimiento	id	integer	procrea
public	reactivos	reactivo_id	smallint	procrea
public	realiza_aviso_seg	id	integer	procrea
public	reca_ahorro	id	integer	procrea
public	reca_contratos	id	integer	procrea
public	recibo_garantias	recibo_garantias_id	integer	procrea
public	recibos	id_recibo	numeric	procrea
public	recibos_folio_ofi	recibo_folio_ofi_id	integer	procrea
public	recibos_folio_ofi_tmp	recibo_folio_ofi_id	integer	procrea
public	recibos_folios_dev	recibo_folio_dev_id	integer	procrea
public	recibos_folios_matriz	recibo_folio_matriz_id	integer	procrea
public	recibos_folio_suc	recibo_folio_suc_id	integer	procrea
public	recibos_folio_suc_tmp	recibo_folio_suc_id	integer	procrea
public	recibos_nominas	recibo_nomina_id	numeric	procrea
public	recibos_res	id_recibo	numeric	procrea
public	reestructuracion	id_reest_s	bigint	procrea
public	reestructuracion_autorizaciones	reestructuracion_autorizacion_id	integer	procrea
public	reestructuracion_canceladas	id_reest_s	bigint	procrea
public	referencia_banco	referencia_banco_id	integer	procrea
public	referencias	id_referencia	integer	procrea
public	referencias_accionistas	referencias_accionista_id	integer	procrea
public	referencias_empleado	referencias_empleado_id	integer	procrea
public	regiones	clave	smallint	procrea
public	regiones_fuentes	regiones_fuentes_id	integer	procrea
public	regiones_une	id	integer	procrea
public	region_telefonia	region_telefonia_id	integer	procrea
public	region_telefonia_estados	region_telefonia_estados_id	integer	procrea
public	region_zona_com	id	integer	procrea
public	registro_prestamo	registro_prestamo_id	integer	procrea
public	relacion_cuentas	relacion_cuentas_id	integer	procrea
public	relacion_transaccion_proveedor	id	integer	procrea
public	reporte_herramientas_cobranza	id	integer	procrea
public	reporte_herramientas_cobranza_eliminados	id	integer	procrea
public	reporte_responsable	id	integer	procrea
public	reportes	reportes_id	integer	procrea
public	reportes_auditoria	peticion_no	bigint	procrea
public	reportes_auditoria_param	reportes_auditoria_param_id	integer	procrea
public	reportes_cartera	id	integer	procrea
public	reportes_fira_periodo	id	integer	procrea
public	representantes	representantes_id	integer	procrea
public	requisitos_producto_inmediato	requisitos_producto_inmediato_id	integer	procrea
public	requisitos_productos	sec	bigint	procrea
public	requisitos_solicitud_credito	requisitos_solicitud_credito_id	integer	procrea
public	rescate_clientes_especiales	id	integer	procrea
public	responsabilidades	responsabilidad_id	integer	procrea
public	responsabilidades_autoriza_solicitud	responsabilidades_autoriza_solicitud_id	integer	procrea
public	responsabilidad_funciones	responsabilidad_funciones_id	integer	procrea
public	respuestas_aspectos_cualitativos	respuestas_aspectos_cualitativos_id	integer	procrea
public	retenciones	retencion_id	integer	procrea
public	retenciones_credito	retenciones_credito_id	integer	procrea
public	retenciones_productos	retenciones_productos_id	integer	procrea
public	riesgo_credito_columnas	columna_id	integer	procrea
public	riesgo_credito_detalle	detalle_id	integer	procrea
public	riesgo_mercado_columnas	columna_id	integer	procrea
public	riesgo_mercado_detalle	detalle_id	integer	procrea
public	rifas	id	integer	procrea
public	rifas_boletos	id	integer	procrea
public	rsdestino	rsdestino_id	integer	procrea
public	saldo_diario	saldo_diario_id	bigint	procrea
public	saldos_ahorro_diarios	id	integer	procrea
public	saldos_diarios_cartera	saldo_diario_cartera_id	bigint	procrea
public	saldos_qna_cartera_comisiones	saldos_qna_cartera_comisiones_id	bigint	procrea
public	sa_tmp_iarchivotransf	sa_tmp_iarchivotransf_id	integer	procrea
public	scripts	scripts_id	integer	procrea
public	seg_prog_09_correos	id	integer	procrea
public	seguimiento	id_seguimiento	integer	procrea
public	seguimiento_comisiones_det	seguimiento_comisiones_det_id	integer	procrea
public	seguimiento_datos	id	integer	procrea
public	seguimiento_doctos_checklist	id	integer	procrea
public	seguimiento_estadistico	seguimiento_estadistico_id	integer	procrea
public	seguimiento_fases	seguimiento_fases_id	integer	procrea
public	seguimiento_referencias	seguimiento_referencias_id	integer	procrea
public	seguimientos_compromisos	id_seg_compromiso	integer	procrea
public	seguimientos_escenarios	id_seg_escenario	integer	procrea
public	seguros	seguro_id	integer	procrea
public	seguros_varios	seguros_varios_id	integer	procrea
public	servicioftp	direccion	character varying	procrea
public	servicios	id	integer	procrea
public	servicios_activos	id	integer	procrea
public	shf_bitacora_envios	shf_bitacora_envio_id	bigint	procrea
public	shf_bitacora_envios_actualizacion	shf_bitacora_envio_id	bigint	procrea
public	shf_comision	id_shf_tasas	integer	procrea
public	shf_comportamiento	shf_comportamiento_id	bigint	procrea
public	shf_consolidacion_informacion	id_shf_consolidacion_informacion	integer	procrea
public	shf_datos_envio	shf_datos_envio_id	bigint	procrea
public	shf_movimientos	id_shf_movimientos	integer	procrea
public	shf_pagos	id_shf_pagos	integer	procrea
public	shf_periodos	id_shf_periodo	integer	procrea
public	shf_saldovencido	id_shf_saldovencido	integer	procrea
public	shf_tasas	id_shf_tasas	integer	procrea
public	simfaa_bitacora	id	integer	procrea
public	simulacion_control	id	integer	procrea
public	simulacion_tratamiento	id	integer	procrea
public	simula_tabla_rangos	simula_tabla_rangos_id	integer	procrea
public	simula_tabla_rangos_detalle	simula_tabla_rangos_detalle_id	integer	procrea
public	socios	socios_id	integer	procrea
public	sol_avales	sol_avales_id	integer	procrea
public	sol_derecho_arco	id	integer	procrea
public	sol_esquemas_detalle	sol_esquemas_detalle_id	integer	procrea
public	sol_evaluacion_variables	sol_evaluacion_variables_id	integer	procrea
public	sol_garantes	sec	bigint	procrea
public	solicitante	numero	character varying	procrea
public	solicitante_correos	solicitante_correos_id	integer	procrea
public	solicitante_domiciliar	solicitante_domiciliar_id	bigint	procrea
public	solicitante_domiciliar_pagos	solicitante_domiciliar_pago_id	bigint	procrea
public	solicitante_domicilios	solicitante_domicilio_id	integer	procrea
public	solicitante_eliminado	numero	character varying	procrea
public	solicitante_fosir	numero	character varying	procrea
public	solicitante_inmueble	id_inmueble	integer	procrea
public	solicitante_representantes	solicitante_representantes_id	integer	procrea
public	solicitante_socios	solicitante_socio_id	integer	procrea
public	solicitud_cambio_nip	solicitud_cambio_id	integer	procrea
public	solicitudes	id_solicitud	bigint	procrea
public	solicitudes_cambios_estatus	solicitud_cambio_estatus_id	integer	procrea
public	solicitudes_cambios_tipos	solicitud_cambio_tipo_id	integer	procrea
public	solicitudes_focir_origen	id_solicitud	bigint	procrea
public	solicitudes_fosir	id_solicitud	bigint	procrea
public	solicitudes_lote	lote_id	integer	procrea
public	solicitudes_rentabilidad	id_solicitud	bigint	procrea
public	solicitud_garantias	secllave	bigint	procrea
public	solicitud_nogaleros	solicitud_id	integer	procrea
public	solicitud_referencias	solicitud_referencias_id	integer	procrea
public	solicitud_referencias_consultas	id	integer	procrea
public	solicitud_subsidio	subsidio_id	integer	procrea
public	sol_referencias	sec	integer	procrea
public	sol_simplificada_gastos	id	integer	procrea
public	sol_simplificada_productos	id	integer	procrea
public	sol_tratamiento	id	bigint	procrea
public	sol_tratamiento_test	id	bigint	procrea
public	sorequisitos_solicitud	id	bigint	procrea
public	sorequisitos_solicitud_historico	id	integer	procrea
public	spei_ahorro_programado	spei_ahorro_programado_id	integer	procrea
public	spei_bitacora	bitacora_id	integer	procrea
public	spei_causas_devolucion	id_devolucion	integer	procrea
public	spei_conciliacion	spei_conciliacion_id	integer	procrea
public	spei_conecta_envio	spei_conecta_envio_id	integer	procrea
public	spei_conecta_recepcion	spei_conecta_recepcion_id	integer	procrea
public	spei_cuentas_clabe	cuenta_clabe	character varying	procrea
public	spei_email_transferencia	id_spei_outgoing	integer	procrea
public	spei_horas_validas	spei_hora_valida_id	integer	procrea
public	spei_incoming	id_institucion_ord	integer	procrea
public	spei_incoming	fh_operacion	date	procrea
public	spei_incoming	cve_rastreo	character varying	procrea
public	spei_incoming_historico	fecha_captura	timestamp without time zone	procrea
public	spei_incoming_historico	id_institucion_ord	integer	procrea
public	spei_incoming_historico	folio_paquete	integer	procrea
public	spei_incoming_historico	folio	integer	procrea
public	spei_instituciones	id_institucion	integer	procrea
public	spei_modulos_aut	modulo_id	integer	procrea
public	spei_outgoing	referencia_numerica	integer	procrea
public	spei_parametros	clave	character varying	procrea
public	spei_referencia	spei_referencia_id	integer	procrea
public	spei_request	id_seq	integer	procrea
public	spei_request_historico	id_seq	integer	procrea
public	spei_status_envio	id_status	integer	procrea
public	spei_usuarios_productos_autorizados	spei_usuario_producto_autorizado_id	integer	procrea
public	subramas_inversion	subrama_id	integer	procrea
public	subsidio_apv	id	integer	procrea
public	subsidio_apv_proyectos	id	integer	procrea
public	subsidio_forma_ingreso	id	smallint	procrea
public	subsidio_modalidad	id	smallint	procrea
public	subsidio_montos	id_solicitud	bigint	procrea
public	subsidio_porcentajes	subsidio_porcentajes_id	integer	procrea
public	subsidio_programa	id	smallint	procrea
public	subsidio_tipo_vivienda	id	smallint	procrea
public	subsidio_ws_apartado	id	integer	procrea
public	subsidio_ws_cancelacion	id	integer	procrea
public	subsidio_ws_consulta	id	integer	procrea
public	sucurales_bancarias	sucurales_bancarias_pk	integer	procrea
public	sucurales_bancarias_region	sec	bigint	procrea
public	sucursal_gestor	id	integer	procrea
public	supervision	no_supervision	bigint	procrea
public	supervision_imagenes	id	integer	procrea
public	supervisores	supervisor_id	integer	procrea
public	supervisores_oficiales	supervisores_oficiales_id	integer	procrea
public	suspension_oficiales	oficial_id	integer	procrea
public	tabla_rangos	rango_id	bigint	procrea
public	tabla_rangos_detalle	tabla_rangos_detalle_id	integer	procrea
public	tabla_rangos_tasaanterior	tabla_rangos_detalle_id	integer	procrea
public	tablero_indicadores	tablero_indicador_id	smallint	procrea
public	tablero_indicadores_composicion_cartera	tablero_indicador_composicion_cartera_id	smallint	procrea
public	tablero_indicadores_formulas	tablero_indicador_formula_id	smallint	procrea
public	tablero_indicadores_formulas_det	tablero_indicador_formula_det_id	smallint	procrea
public	tablero_indicadores_realizado	tablero_indicadores_realizado_id	integer	procrea
public	tabulador_ahorro	tabulador_ahorro_id	integer	procrea
public	tabulador_caja_catalogo	id	integer	procrea
public	tabulador_retiro_caja_bita	id	bigint	procrea
public	tabulador_retiro_ministra	id	integer	procrea
public	tabulador_retiro_ministra_caja	id	integer	procrea
public	tabulador_subsidio	tabulador_subsidio_id	smallint	procrea
public	tabulador_subsidio_det	tabulador_subsidio_det_id	smallint	procrea
public	tactiv	tipo	smallint	procrea
public	tasas	clave	smallint	procrea
public	techo_fuentes	techo_fuentes_id	integer	procrea
public	telefonos_verificacion_dom	id	integer	procrea
public	telefonos_verificacion_dom_historico	id	integer	procrea
public	tiempos_espera	id	integer	procrea
public	tipo_auditoria	clave	character varying	procrea
public	tipo_cambio	tipo_cambio_id	integer	procrea
public	tipo_cliente_forzado	id	bigint	procrea
public	tipo_cliente_historico	id	bigint	procrea
public	tipocredito	clave	character varying	procrea
public	tipo_credito_simulador	id	integer	procrea
public	tipo_cuentas_contables	id	bigint	procrea
public	tipo_identificacion	id	integer	procrea
public	tipo_rendimiento_inversion	id	integer	procrea
public	tipos_activos	tipo_activo_id	integer	procrea
public	tipos_ahorro	tipo_ahorro_id	integer	procrea
public	tipos_aportaciones	tipo_aportacion_id	integer	procrea
public	tipos_asoc	id	integer	procrea
public	tipos_bloqueo	id_tipo_bloqueo	integer	procrea
public	tipos_cargo	id	integer	procrea
public	tipos_clientes	id	integer	procrea
public	tipos_cuentas_circulo	tipo_cuenta	character varying	procrea
public	tipos_depositos	tipos_depositos_id	integer	procrea
public	tipos_garantias	tipo_garantia_id	smallint	procrea
public	tipos_gastos	tipo_gasto_id	integer	procrea
public	tipos_inversion	id	integer	procrea
public	tipos_movtos	tipos_movto_id	smallint	procrea
public	tipos_movtos_aportaciones	tipo_movto_aportacion_id	integer	procrea
public	tipos_nominas	id	numeric	procrea
public	tipo_soc	clave	smallint	procrea
public	tipos_retencion	id	integer	procrea
public	tipos_sociedades	tipo_sociedad_id	integer	procrea
public	tipo_visita	id	integer	procrea
public	tmp_cobranza_reest	tmp_cobranza_reest_id	bigint	procrea
public	tmp_concentrado_mesajes	tmp_concentrado_mesajes_id	integer	procrea
public	tmp_control_calificacion	control	character varying	procrea
public	tmp_credito_reest	control	character varying	procrea
public	tmp_datos_mensajes	id	bigint	procrea
public	tmp_finiquito	acceso_id	bigint	procrea
public	tmp_integracion_credito	tmp_integracion_credito_id	bigint	procrea
public	tmp_md5	id	bigint	procrea
public	tmp_mensaje_celular	id	integer	procrea
public	tmp_pagares_reest	no_pagares	integer	procrea
public	tmp_pagos_reest	sec	bigint	procrea
public	tmp_saldos_ahorro_diarios_p1	cuenta	character varying	procrea
public	tmp_saldos_ahorro_diarios_p2	cuenta	character varying	procrea
public	token_historial	id_token	integer	procrea
public	trab_ant	trab_ant_id	integer	procrea
public	transacciones_cero	id	bigint	procrea
public	transacciones_sms	id	integer	procrea
public	transacciones_versiones	transaccion_version_id	integer	procrea
public	transferencias	transferencia_id	bigint	procrea
public	trimestres	id	integer	procrea
public	turnos	turno_id	smallint	procrea
public	tygpersonas	persona_id	numeric	procrea
public	tygpersonas_gastos	personas_gastos_id	numeric	procrea
public	unidad	tipo	smallint	procrea
public	unidades	num	smallint	procrea
public	usuario_ofi_cred_rel	usuario_ofi_cred_rel_id	integer	procrea
public	usuario_responsabilidad	usuario_responsabilidad_id	integer	procrea
public	usuarios	usuario_id	integer	procrea
public	usuarios_menus	menu_id	integer	procrea
public	usuarios_menus	usuario_id	integer	procrea
public	usuarios_tabla	usuario_id	integer	procrea
public	vacaciones	vacaciones_id	integer	procrea
public	validaciones_nubarium	id	integer	procrea
public	validaciones_tratamiento	validaciones_tratamiento_id	integer	procrea
public	valor_cat	id	integer	procrea
public	variables	clave	smallint	procrea
public	veinte	num	smallint	procrea
public	venta	venta_id	integer	procrea
public	ventas	id_venta	integer	procrea
public	verificacion_domiciliaria_activa	id	integer	procrea
public	verificacion_domiciliaria_omitida	id	integer	procrea
public	verificacion_domiciliaria_producto	id	integer	procrea
public	verificaciones_domicilio	id	integer	procrea
public	verificaciones_domicilio_historico	id	integer	procrea
public	versiones	versiones_id	integer	procrea
public	version_layout_columnas	id	integer	procrea
public	version_layout_detalle	id	integer	procrea
public	viabilidad_omision_control	id	integer	procrea
public	viabilidad_simplificada_montos	id	integer	procrea
public	viabilidad_simplificada_montos_solicitud	id	integer	procrea
public	viaticos	viaticos_id	integer	procrea
public	visita_cnbv	id	integer	procrea
public	zona	clave	character varying	procrea
public	zona_cat_prin	id	integer	procrea
public	zona_comercial	id	integer	procrea
public	zona_economica	zona_economica_id	integer	procrea
public	zona_principal	id	integer	procrea
public	zonas_sucursales	id	integer	procrea
public	zona_telefonia	zona_telefonia_id	integer	procrea
\.


--
-- PostgreSQL database dump complete
--

--
-- Database "replication_db" dump
--

--
-- PostgreSQL database dump
--

-- Dumped from database version 15.8 (Debian 15.8-1.pgdg100+1)
-- Dumped by pg_dump version 15.8 (Debian 15.8-1.pgdg100+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: replication_db; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE replication_db WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'C.UTF-8';


ALTER DATABASE replication_db OWNER TO postgres;

\connect replication_db

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.audit_log (
    id integer NOT NULL,
    source_id integer,
    event_type character(6),
    table_name text NOT NULL,
    keys text[] NOT NULL,
    key_value text[],
    changed_at timestamp without time zone DEFAULT now(),
    status boolean DEFAULT false,
    group_id integer NOT NULL,
    key_value_old text[],
    CONSTRAINT audit_log_event_type_check CHECK ((event_type = ANY (ARRAY['INSERT'::bpchar, 'UPDATE'::bpchar, 'DELETE'::bpchar])))
);


ALTER TABLE public.audit_log OWNER TO postgres;

--
-- Name: audit_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.audit_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.audit_log_id_seq OWNER TO postgres;

--
-- Name: audit_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.audit_log_id_seq OWNED BY public.audit_log.id;


--
-- Name: db_config; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.db_config (
    id integer NOT NULL,
    host text NOT NULL,
    port integer NOT NULL,
    database text NOT NULL,
    db_user text NOT NULL,
    password text NOT NULL
);


ALTER TABLE public.db_config OWNER TO postgres;

--
-- Name: db_config_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.db_config_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.db_config_id_seq OWNER TO postgres;

--
-- Name: db_config_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.db_config_id_seq OWNED BY public.db_config.id;


--
-- Name: encrypted_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.encrypted_data (
    id integer NOT NULL,
    encrypted_value text NOT NULL
);


ALTER TABLE public.encrypted_data OWNER TO postgres;

--
-- Name: encrypted_data_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.encrypted_data_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.encrypted_data_id_seq OWNER TO postgres;

--
-- Name: encrypted_data_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.encrypted_data_id_seq OWNED BY public.encrypted_data.id;


--
-- Name: error_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.error_log (
    id integer NOT NULL,
    audit_log_id integer,
    error_date timestamp without time zone,
    error_message text
);


ALTER TABLE public.error_log OWNER TO postgres;

--
-- Name: error_log2; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.error_log2 (
    id integer NOT NULL,
    audit_log_id integer,
    error_date timestamp without time zone,
    error_message text
);


ALTER TABLE public.error_log2 OWNER TO postgres;

--
-- Name: error_log2_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.error_log2_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.error_log2_id_seq OWNER TO postgres;

--
-- Name: error_log2_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.error_log2_id_seq OWNED BY public.error_log2.id;


--
-- Name: error_log_id_seq1; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.error_log_id_seq1
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.error_log_id_seq1 OWNER TO postgres;

--
-- Name: error_log_id_seq1; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.error_log_id_seq1 OWNED BY public.error_log.id;


--
-- Name: replication_groups; Type: TABLE; Schema: public; Owner: replicator_user
--

CREATE TABLE public.replication_groups (
    id integer NOT NULL,
    status integer DEFAULT 0 NOT NULL,
    source integer NOT NULL,
    target integer NOT NULL,
    CONSTRAINT replication_groups_status_check CHECK ((status = ANY (ARRAY[0, 1, 2])))
);


ALTER TABLE public.replication_groups OWNER TO replicator_user;

--
-- Name: COLUMN replication_groups.status; Type: COMMENT; Schema: public; Owner: replicator_user
--

COMMENT ON COLUMN public.replication_groups.status IS '0 = Libre, 1 = En proceso, 2 = Error';


--
-- Name: replication_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: replicator_user
--

CREATE SEQUENCE public.replication_groups_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.replication_groups_id_seq OWNER TO replicator_user;

--
-- Name: replication_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: replicator_user
--

ALTER SEQUENCE public.replication_groups_id_seq OWNED BY public.replication_groups.id;


--
-- Name: replication_groups_tables; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.replication_groups_tables (
    id integer NOT NULL,
    table_schema text NOT NULL,
    table_name text NOT NULL,
    group_id integer NOT NULL
);


ALTER TABLE public.replication_groups_tables OWNER TO postgres;

--
-- Name: replication_groups_tables_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.replication_groups_tables_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.replication_groups_tables_id_seq OWNER TO postgres;

--
-- Name: replication_groups_tables_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.replication_groups_tables_id_seq OWNED BY public.replication_groups_tables.id;


--
-- Name: v_audit_log; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_audit_log AS
 SELECT a.id,
    a.event_type,
    cs.host AS source_host,
    cs.database AS source_database,
    rgt.table_schema,
    rgt.table_name,
    a.keys,
    a.key_value,
    a.changed_at,
    a.status,
    a.group_id,
    a.key_value_old,
    ct.host AS target_host,
    ct.database AS target_database
   FROM ((((public.audit_log a
     JOIN public.replication_groups_tables rgt ON (((rgt.group_id = a.group_id) AND (rgt.table_schema = (string_to_array(a.table_name, '.'::text))[1]) AND (rgt.table_name = (string_to_array(a.table_name, '.'::text))[2]))))
     JOIN public.replication_groups rg ON ((rg.id = a.group_id)))
     JOIN public.db_config cs ON ((cs.id = rg.source)))
     JOIN public.db_config ct ON ((ct.id = rg.target)));


ALTER TABLE public.v_audit_log OWNER TO postgres;

--
-- Name: v_replication_groups; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_replication_groups AS
 SELECT rgt.table_schema,
    rgt.table_name,
    cs.host AS source_host,
    cs.database AS source_database,
    ct.host AS target_host,
    ct.database AS target_database
   FROM (((public.replication_groups_tables rgt
     JOIN public.replication_groups rg ON ((rg.id = rgt.group_id)))
     JOIN public.db_config cs ON ((cs.id = rg.source)))
     JOIN public.db_config ct ON ((ct.id = rg.target)));


ALTER TABLE public.v_replication_groups OWNER TO postgres;

--
-- Name: audit_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_log ALTER COLUMN id SET DEFAULT nextval('public.audit_log_id_seq'::regclass);


--
-- Name: db_config id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.db_config ALTER COLUMN id SET DEFAULT nextval('public.db_config_id_seq'::regclass);


--
-- Name: encrypted_data id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.encrypted_data ALTER COLUMN id SET DEFAULT nextval('public.encrypted_data_id_seq'::regclass);


--
-- Name: error_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.error_log ALTER COLUMN id SET DEFAULT nextval('public.error_log_id_seq1'::regclass);


--
-- Name: error_log2 id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.error_log2 ALTER COLUMN id SET DEFAULT nextval('public.error_log2_id_seq'::regclass);


--
-- Name: replication_groups id; Type: DEFAULT; Schema: public; Owner: replicator_user
--

ALTER TABLE ONLY public.replication_groups ALTER COLUMN id SET DEFAULT nextval('public.replication_groups_id_seq'::regclass);


--
-- Name: replication_groups_tables id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.replication_groups_tables ALTER COLUMN id SET DEFAULT nextval('public.replication_groups_tables_id_seq'::regclass);


--
-- Data for Name: audit_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.audit_log (id, source_id, event_type, table_name, keys, key_value, changed_at, status, group_id, key_value_old) FROM stdin;
181	26	DELETE	public.t1	{identidicador,nombre}	\N	2025-02-27 16:22:18.983948	t	2	{13,sss}
179	24	UPDATE	public.t1	{identidicador,nombre}	{12,lll}	2025-02-27 16:19:34.796857	t	2	{12,www}
180	25	INSERT	public.t1	{identidicador,nombre}	{13,sss}	2025-02-27 16:21:23.965418	t	2	\N
182	5	INSERT	public.t2	{prim,fecha}	{4,2024-01-01}	2025-02-19 15:52:15.002252	t	2	\N
184	29	UPDATE	public.t2	{prim,fecha}	{4,2024-01-01}	2025-03-07 17:21:54.695623	t	2	{4,2024-01-01}
185	30	UPDATE	public.t2	{prim,fecha}	{4,2024-02-02}	2025-03-07 17:44:02.872508	t	2	{4,2024-01-01}
186	31	DELETE	public.t2	{prim,fecha}	\N	2025-03-07 18:19:36.293849	t	2	{4,2024-02-02}
187	32	DELETE	public.t2	{prim,fecha}	\N	2025-03-07 18:21:18.421711	t	2	{1,2024-01-01}
188	33	DELETE	public.t2	{prim,fecha}	\N	2025-03-07 18:21:18.421711	t	2	{3,2024-01-01}
\.


--
-- Data for Name: db_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.db_config (id, host, port, database, db_user, password) FROM stdin;
4	localhost	5432	prueba2	cdc	Z0FBQUFBQm5zMGxNdlNydmNEOFlUTFRsY3JIXzZSOTJPTWo0aGg1UEh1cjdYSmZGRGRJWFNJV3J3bUo4cUs2NEdqX2dVSXVOdm4tTEpVcGFDTXJycmNrN3hMYldJZW1Yenc9PQ==
5	172.24.0.14	5432	test	postgres	Z0FBQUFBQm50emwtSF9veTJGREZSVFZvRVlwTHFZb2hpdGhweV9zejZ2cDVZR2xEY1ZFY3pOdUpySG5UVlhDT1MzeUlqQnJpSWh5eWxURVBibzJwaG5XZXk4aW5jWmZOY3c9PQ==
6	172.24.0.14	5432	prueba2	postgres	Z0FBQUFBQm50em1qT1NZdGRvNHFaYm9uaGljN0l2OVFhdy1rcmdfcDdYbWI2NUtrTzl6RlJ1SGRFUk5pelVFM2lZNGNxTU1ybHI0ZzViNXVMNWh5N0lWVEYxRC1MRGxHbVE9PQ==
1	_gbo_	1	_gbo_	gbo	gAAAAABnuIuhFXvcbeZfFmGMyTmXvoXmXJA3tIrcygEEQsGRq7NiV357YRSFvTHHb-TBgM0RMNtOZ6viq8DdritcGF74ygt5CXpVdEzUL3l7257SPHLqoga60Tja0H9_qubs21VsJ6dpF-qtavMh0oKIVOm9UgMzEA==
2	localhost	5432	test	cdc	Z0FBQUFBQm51SXlBME9rSXFVREZsVUtad0JUV01MQWZZTHpiVi1ZbDgzSFNnVVYySFIxWFBESmVSV1RwMjdaNm5jNnlPb2xyYzI4SEpxNkRlVW5DVzRJOGFqOVZuLXpSQmc9PQ==
\.


--
-- Data for Name: encrypted_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.encrypted_data (id, encrypted_value) FROM stdin;
1	gAAAAABnuHTperqkJFlp2oRGURuUUk_VvWbfzzUGqhamkdhc25YFxSqD55XFfQuksUMU2-0YIq1Yim-XHPtZ3zNlsCUNxgOv-ETaFZ1986WyRprzi9a8tgxx7HNsoXAtX_z_3I0_XQiNIdOxCoY5n64p_b9ydK8tdg==
2	gAAAAABnuH6QJiSgm90O3mT0m71me_GVhJ1aApK8OX7e6y2D-T19gmG75LaWi6_H2Ujov1lMikCuSKOQHP4lxqL0pUlEI5RvbBR7YPamHSVYkxVrR5gZILQacYw-XyWx6APVEPJEVnVuzHFTekpsMleuZZESetr69A==
\.


--
-- Data for Name: error_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.error_log (id, audit_log_id, error_date, error_message) FROM stdin;
1	\N	2025-02-27 03:08:15.854499	Error en grupo 2: relation "public.t1" does not exist\nLINE 2:     MERGE INTO public.t1 AS target\n                       ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/replicador.py", line 247, in process_group\n    tgt_cursor.execute(merge_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^\npsycopg2.errors.UndefinedTable: relation "public.t1" does not exist\nLINE 2:     MERGE INTO public.t1 AS target\n                       ^\n\n
2	\N	2025-02-27 03:11:03.267197	Error en grupo 2: relation "public.t1" does not exist\nLINE 2:     MERGE INTO public.t1 AS target\n                       ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/replicador.py", line 248, in process_group\n    tgt_cursor.execute(merge_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^\npsycopg2.errors.UndefinedTable: relation "public.t1" does not exist\nLINE 2:     MERGE INTO public.t1 AS target\n                       ^\n\n
3	\N	2025-02-27 03:15:20.653865	Error en grupo 2: relation "public.t1" does not exist\nLINE 2:     MERGE INTO public.t1 AS target\n                       ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/replicador.py", line 250, in process_group\n    tgt_cursor.execute(merge_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^\npsycopg2.errors.UndefinedTable: relation "public.t1" does not exist\nLINE 2:     MERGE INTO public.t1 AS target\n                       ^\n\n
4	\N	2025-02-27 03:20:54.205415	Error en grupo 8: syntax error at or near "WHEN"\nLINE 7:     WHEN NOT MATCHED THEN\n            ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/replicador.py", line 250, in process_group\n    tgt_cursor.execute(merge_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^\npsycopg2.errors.SyntaxError: syntax error at or near "WHEN"\nLINE 7:     WHEN NOT MATCHED THEN\n            ^\n\n
5	\N	2025-02-27 03:20:54.205922	Error en grupo 9: column "fecha" is of type date but expression is of type text\nLINE 6:       UPDATE SET nombre = source.nombre, fecha = source.fech...\n                                                         ^\nHINT:  You will need to rewrite or cast the expression.\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/replicador.py", line 250, in process_group\n    tgt_cursor.execute(merge_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^\npsycopg2.errors.DatatypeMismatch: column "fecha" is of type date but expression is of type text\nLINE 6:       UPDATE SET nombre = source.nombre, fecha = source.fech...\n                                                         ^\nHINT:  You will need to rewrite or cast the expression.\n\n
6	\N	2025-02-27 03:27:15.943868	Error en grupo 8: syntax error at or near "WHEN"\nLINE 7:     WHEN NOT MATCHED THEN\n            ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/replicador.py", line 250, in process_group\n    tgt_cursor.execute(merge_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^\npsycopg2.errors.SyntaxError: syntax error at or near "WHEN"\nLINE 7:     WHEN NOT MATCHED THEN\n            ^\n\n
7	\N	2025-02-27 03:31:39.575673	Error en grupo 8: syntax error at or near "WHEN"\nLINE 7:     WHEN NOT MATCHED THEN\n            ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/replicador.py", line 251, in process_group\n    tgt_cursor.execute(merge_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^\npsycopg2.errors.SyntaxError: syntax error at or near "WHEN"\nLINE 7:     WHEN NOT MATCHED THEN\n            ^\n\n
8	\N	2025-02-27 03:35:48.208194	Error en grupo 8: syntax error at or near "WHEN"\nLINE 7:     WHEN NOT MATCHED THEN\n            ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/replicador.py", line 256, in process_group\n    tgt_cursor.execute(merge_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^\npsycopg2.errors.SyntaxError: syntax error at or near "WHEN"\nLINE 7:     WHEN NOT MATCHED THEN\n            ^\n\n
9	\N	2025-02-27 03:39:33.637937	Error en grupo 8: syntax error at or near "WHEN"\nLINE 7:     WHEN NOT MATCHED THEN\n            ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/replicador.py", line 256, in process_group\n    tgt_cursor.execute(merge_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^\npsycopg2.errors.SyntaxError: syntax error at or near "WHEN"\nLINE 7:     WHEN NOT MATCHED THEN\n            ^\n\n
10	\N	2025-02-27 22:37:20.010435	Error en grupo 2: cannot access local variable 'condition' where it is not associated with a value\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 254, in process_group\n    print(f"\\n\\nGrupo {group_id} - Procesando registro id {audit_id}: {event_type} en {table_name} con condición [{condition}]")\n                                                                                                                   ^^^^^^^^^\nUnboundLocalError: cannot access local variable 'condition' where it is not associated with a value\n
11	\N	2025-02-27 22:39:04.338855	Error en grupo 2: 'list' object has no attribute 'startswith'\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 275, in process_group\n    condition = build_condition(keys_text, key_values_text)\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 78, in build_condition\n    keys = parse_array(keys_text)\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 53, in parse_array\n    if text.startswith("{") and text.endswith("}"):\n       ^^^^^^^^^^^^^^^\nAttributeError: 'list' object has no attribute 'startswith'\n
12	\N	2025-02-27 23:35:14.647653	Error en grupo 2: not enough values to unpack (expected 8, got 7)\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 235, in process_group\n    grp_id, table_name, keys_text, key_values_text, event_type, changed_at, audit_id, key_value_old = rec[:8]\n    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\nValueError: not enough values to unpack (expected 8, got 7)\n
13	\N	2025-02-27 23:41:33.506902	Error en grupo 2: not enough values to unpack (expected 8, got 7)\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 235, in process_group\n    grp_id, table_name, keys_text, key_values_text, event_type, changed_at, audit_id, key_value_old = rec[:8]\n    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\nValueError: not enough values to unpack (expected 8, got 7)\n
14	\N	2025-02-27 23:43:55.164664	Error en grupo 2: 'list' object has no attribute 'startswith'\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 236, in process_group\n    condition = build_condition(keys_text, key_values_text)\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 78, in build_condition\n    keys = parse_array(keys_text)\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 53, in parse_array\n    if text.startswith("{") and text.endswith("}"):\n       ^^^^^^^^^^^^^^^\nAttributeError: 'list' object has no attribute 'startswith'\n
15	\N	2025-02-27 23:49:55.51517	Error en grupo 2: 'list' object has no attribute 'split'\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 264, in process_group\n    where_condition = " AND ".join([f"{col} = {old_val}" for col, old_val in zip(columns, key_value_old.split(","))])\n                                                                                          ^^^^^^^^^^^^^^^^^^^\nAttributeError: 'list' object has no attribute 'split'\n
16	\N	2025-03-06 14:25:24.734736	Error en grupo 2: 'list' object has no attribute 'split'\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 264, in process_group\n    where_condition = " AND ".join([f"{col} = {old_val}" for col, old_val in zip(columns, key_value_old.split(","))])\n                                                                                          ^^^^^^^^^^^^^^^^^^^\nAttributeError: 'list' object has no attribute 'split'\n
17	\N	2025-03-06 14:32:25.545685	Error en grupo 2: column "lll" does not exist\nLINE 1: UPDATE public.t1 SET identidicador = 12, nombre = lll, unica...\n                                                          ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 267, in process_group\n    tgt_cursor.execute(update_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^\npsycopg2.errors.UndefinedColumn: column "lll" does not exist\nLINE 1: UPDATE public.t1 SET identidicador = 12, nombre = lll, unica...\n                                                          ^\n\n
18	\N	2025-03-06 14:58:37.531828	Error en UPDATE para public.t1: 'list' object has no attribute 'split'
19	\N	2025-03-06 14:58:37.543355	Error en DELETE para public.t1: syntax error at or near ";"\nLINE 1: DELETE FROM public.t1 WHERE ;\n                                    ^\n
20	\N	2025-03-06 15:13:27.434375	Error en grupo 2: column "lll" does not exist\nLINE 1: UPDATE public.t1 SET identidicador = 12, nombre = lll, unica...\n                                                          ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 267, in process_group\n    tgt_cursor.execute(update_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^\npsycopg2.errors.UndefinedColumn: column "lll" does not exist\nLINE 1: UPDATE public.t1 SET identidicador = 12, nombre = lll, unica...\n                                                          ^\n\n
21	\N	2025-03-06 15:30:08.792032	Error en grupo 2: syntax error at or near ";"\nLINE 1: DELETE FROM public.t1 WHERE ;\n                                    ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 238, in process_group\n    tgt_cursor.execute(delete_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^\npsycopg2.errors.SyntaxError: syntax error at or near ";"\nLINE 1: DELETE FROM public.t1 WHERE ;\n                                    ^\n\n
22	\N	2025-03-07 16:42:58.072263	Error en grupo 2: column "aaa" does not exist\nLINE 1: ...T INTO public.t2 (prim, nombre, fecha) VALUES (4, aaa, 2024-...\n                                                             ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 230, in process_group\n    tgt_cursor.execute(insert_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^\npsycopg2.errors.UndefinedColumn: column "aaa" does not exist\nLINE 1: ...T INTO public.t2 (prim, nombre, fecha) VALUES (4, aaa, 2024-...\n                                                             ^\n\n
23	\N	2025-03-07 16:53:14.441662	Error en grupo 2: float() argument must be a string or a real number, not 'datetime.date'\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 227, in process_group\n    insert_query = f"INSERT INTO {table_name} ({', '.join(columns)}) VALUES ({', '.join(map(format_value, row))});"\n                                                                              ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 67, in format_value\n    float(val)\n    ~~~~~^^^^^\nTypeError: float() argument must be a string or a real number, not 'datetime.date'\n
24	\N	2025-03-07 16:56:05.531416	Error en grupo 2: column "fecha" is of type date but expression is of type integer\nLINE 1: ...public.t2 (prim, nombre, fecha) VALUES (4, 'aaa', 2024-01-01...\n                                                             ^\nHINT:  You will need to rewrite or cast the expression.\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 227, in process_group\n    tgt_cursor.execute(insert_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^\npsycopg2.errors.DatatypeMismatch: column "fecha" is of type date but expression is of type integer\nLINE 1: ...public.t2 (prim, nombre, fecha) VALUES (4, 'aaa', 2024-01-01...\n                                                             ^\nHINT:  You will need to rewrite or cast the expression.\n\n
25	\N	2025-03-07 17:18:35.512302	Error en grupo 2: syntax error at or near ";"\nLINE 1: ...2 SET prim = 4, nombre = 'sss', fecha = '2024-01-01' WHERE ;\n                                                                      ^\n\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 236, in process_group\n    tgt_cursor.execute(update_query)\n    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^\npsycopg2.errors.SyntaxError: syntax error at or near ";"\nLINE 1: ...2 SET prim = 4, nombre = 'sss', fecha = '2024-01-01' WHERE ;\n                                                                      ^\n\n
26	\N	2025-03-07 17:40:28.922082	Error en grupo 2: 'list' object has no attribute 'split'\nTraceback (most recent call last):\n  File "/var/lib/postgresql/cdcpy/cdc.py", line 234, in process_group\n    key_columns = keys_text.split(',')  # Obtiene los nombres de las claves primarias\n                  ^^^^^^^^^^^^^^^\nAttributeError: 'list' object has no attribute 'split'\n
\.


--
-- Data for Name: error_log2; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.error_log2 (id, audit_log_id, error_date, error_message) FROM stdin;
\.


--
-- Data for Name: replication_groups; Type: TABLE DATA; Schema: public; Owner: replicator_user
--

COPY public.replication_groups (id, status, source, target) FROM stdin;
9	2	4	5
8	2	4	6
1	2	2	5
2	0	4	6
\.


--
-- Data for Name: replication_groups_tables; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.replication_groups_tables (id, table_schema, table_name, group_id) FROM stdin;
1	public	test	1
2	public	test2	1
3	schema2	test	1
4	public	t1	2
18	public	t2	2
20	public	cr_creditos_siiof	8
21	public	examen_asignado	8
22	public	insti_saldos	8
23	public	interes	8
24	public	layout_procesos_cargas	8
25	public	prog_metas_anuales	8
26	public	rescate_clientes_especiales	8
27	public	spei_incoming	8
28	public	spei_incoming_historico	8
29	public	usuarios_menus	8
19	public	buro_nombres	8
31	schema2	t2	9
\.


--
-- Name: audit_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.audit_log_id_seq', 188, true);


--
-- Name: db_config_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.db_config_id_seq', 8, true);


--
-- Name: encrypted_data_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.encrypted_data_id_seq', 2, true);


--
-- Name: error_log2_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.error_log2_id_seq', 1, false);


--
-- Name: error_log_id_seq1; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.error_log_id_seq1', 1, false);


--
-- Name: replication_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: replicator_user
--

SELECT pg_catalog.setval('public.replication_groups_id_seq', 9, true);


--
-- Name: replication_groups_tables_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.replication_groups_tables_id_seq', 31, true);


--
-- Name: audit_log audit_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT audit_log_pkey PRIMARY KEY (id);


--
-- Name: db_config db_config_host_database_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.db_config
    ADD CONSTRAINT db_config_host_database_key UNIQUE (host, database);


--
-- Name: db_config db_config_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.db_config
    ADD CONSTRAINT db_config_pkey PRIMARY KEY (id);


--
-- Name: encrypted_data encrypted_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.encrypted_data
    ADD CONSTRAINT encrypted_data_pkey PRIMARY KEY (id);


--
-- Name: replication_groups replication_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: replicator_user
--

ALTER TABLE ONLY public.replication_groups
    ADD CONSTRAINT replication_groups_pkey PRIMARY KEY (id);


--
-- Name: replication_groups_tables replication_groups_tables_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.replication_groups_tables
    ADD CONSTRAINT replication_groups_tables_pkey PRIMARY KEY (id);


--
-- Name: audit_log fk_audit_log_db_config; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT fk_audit_log_db_config FOREIGN KEY (group_id) REFERENCES public.replication_groups(id) ON DELETE RESTRICT;


--
-- Name: error_log2 fk_audit_log_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.error_log2
    ADD CONSTRAINT fk_audit_log_id FOREIGN KEY (audit_log_id) REFERENCES public.audit_log(id) ON DELETE RESTRICT;


--
-- Name: replication_groups fk_replication_groups_db_config_source; Type: FK CONSTRAINT; Schema: public; Owner: replicator_user
--

ALTER TABLE ONLY public.replication_groups
    ADD CONSTRAINT fk_replication_groups_db_config_source FOREIGN KEY (source) REFERENCES public.db_config(id) ON DELETE RESTRICT;


--
-- Name: replication_groups fk_replication_groups_db_config_target; Type: FK CONSTRAINT; Schema: public; Owner: replicator_user
--

ALTER TABLE ONLY public.replication_groups
    ADD CONSTRAINT fk_replication_groups_db_config_target FOREIGN KEY (target) REFERENCES public.db_config(id) ON DELETE RESTRICT;


--
-- Name: replication_groups_tables fk_replication_groups_table_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.replication_groups_tables
    ADD CONSTRAINT fk_replication_groups_table_id FOREIGN KEY (group_id) REFERENCES public.replication_groups(id) ON DELETE RESTRICT;


--
-- Name: DATABASE replication_db; Type: ACL; Schema: -; Owner: postgres
--

GRANT CONNECT ON DATABASE replication_db TO replicator_user;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT ALL ON SCHEMA public TO replicator_user;


--
-- Name: TABLE audit_log; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,REFERENCES,DELETE,UPDATE ON TABLE public.audit_log TO replicator_user;


--
-- Name: TABLE db_config; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES ON TABLE public.db_config TO replicator_user;


--
-- Name: TABLE encrypted_data; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,REFERENCES,DELETE,UPDATE ON TABLE public.encrypted_data TO replicator_user;


--
-- Name: TABLE error_log; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,REFERENCES,DELETE,UPDATE ON TABLE public.error_log TO replicator_user;


--
-- Name: TABLE error_log2; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,REFERENCES,DELETE,UPDATE ON TABLE public.error_log2 TO replicator_user;


--
-- Name: TABLE replication_groups_tables; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,REFERENCES,DELETE,UPDATE ON TABLE public.replication_groups_tables TO replicator_user;


--
-- Name: TABLE v_audit_log; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,REFERENCES,DELETE,UPDATE ON TABLE public.v_audit_log TO replicator_user;


--
-- Name: TABLE v_replication_groups; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,REFERENCES,DELETE,UPDATE ON TABLE public.v_replication_groups TO replicator_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT SELECT,INSERT,REFERENCES,DELETE,UPDATE ON TABLES  TO replicator_user;


--
-- PostgreSQL database dump complete
--

--
-- PostgreSQL database cluster dump complete
--

