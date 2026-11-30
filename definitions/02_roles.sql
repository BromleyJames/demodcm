-- =====================================================================
-- Access Roles - aligned to objects, one role per data layer
-- =====================================================================

-- RW = Read/Write

-- raw_{{env_suffix}}
define role ar_raw_{{env_suffix}}_rw;
grant role ar_raw_{{env_suffix}}_rw to role securityadmin;

grant usage on database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_rw;

grant usage, create table, create view, create stage
    on all schemas in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_rw;

grant usage, create table, create view, create stage
    on future schemas in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_rw;

grant select, insert, update, delete, truncate
    on future tables in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_rw;

grant select, insert, update, delete, truncate
    on all tables in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_rw;

grant select
    on future views in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_rw;

grant select
    on all views in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_rw;


-- staging_{{env_suffix}}
define role ar_staging_{{env_suffix}}_rw;
grant role ar_staging_{{env_suffix}}_rw to role securityadmin;

grant usage on database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_rw;

grant usage, create table, create view
    on all schemas in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_rw;

grant usage, create table, create view
    on future schemas in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_rw;

grant select, insert, update, delete, truncate
    on future tables in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_rw;

grant select, insert, update, delete, truncate
    on all tables in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_rw;

grant select
    on future views in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_rw;

grant select
    on all views in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_rw;


-- intermediate_{{env_suffix}}
define role ar_intermediate_{{env_suffix}}_rw;
grant role ar_intermediate_{{env_suffix}}_rw to role securityadmin;

grant usage on database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_rw;

grant usage, create table, create view
    on all schemas in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_rw;

grant usage, create table, create view
    on future schemas in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_rw;

grant select, insert, update, delete, truncate
    on future tables in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_rw;

grant select, insert, update, delete, truncate
    on all tables in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_rw;

grant select
    on future views in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_rw;

grant select
    on all views in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_rw;


-- marts_{{env_suffix}}
define role ar_marts_{{env_suffix}}_rw;
grant role ar_marts_{{env_suffix}}_rw to role securityadmin;

grant usage on database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_rw;

grant usage, create table, create view
    on all schemas in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_rw;

grant usage, create table, create view
    on future schemas in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_rw;

grant select, insert, update, delete, truncate
    on future tables in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_rw;

grant select, insert, update, delete, truncate
    on all tables in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_rw;

grant select
    on future views in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_rw;

grant select
    on all views in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_rw;


-- =====================================================================
-- Read-only Access Roles
-- =====================================================================

-- raw_{{env_suffix}}
define role ar_raw_{{env_suffix}}_ro;
grant role ar_raw_{{env_suffix}}_ro to role securityadmin;

grant usage on database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_ro;

grant usage on all schemas in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_ro;

grant usage on future schemas in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_ro;

grant select on future tables in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_ro;

grant select on all tables in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_ro;

grant select on future views in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_ro;

grant select on all views in database raw_{{env_suffix}}
    to role ar_raw_{{env_suffix}}_ro;


-- staging_{{env_suffix}}
define role ar_staging_{{env_suffix}}_ro;
grant role ar_staging_{{env_suffix}}_ro to role securityadmin;

grant usage on database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_ro;

grant usage on all schemas in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_ro;

grant usage on future schemas in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_ro;

grant select on future tables in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_ro;

grant select on all tables in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_ro;

grant select on future views in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_ro;

grant select on all views in database staging_{{env_suffix}}
    to role ar_staging_{{env_suffix}}_ro;


-- intermediate_{{env_suffix}}
define role ar_intermediate_{{env_suffix}}_ro;
grant role ar_intermediate_{{env_suffix}}_ro to role securityadmin;

grant usage on database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_ro;

grant usage on all schemas in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_ro;

grant usage on future schemas in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_ro;

grant select on future tables in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_ro;

grant select on all tables in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_ro;

grant select on future views in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_ro;

grant select on all views in database intermediate_{{env_suffix}}
    to role ar_intermediate_{{env_suffix}}_ro;


-- marts_{{env_suffix}}
define role ar_marts_{{env_suffix}}_ro;
grant role ar_marts_{{env_suffix}}_ro to role securityadmin;

grant usage on database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_ro;

grant usage on all schemas in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_ro;

grant usage on future schemas in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_ro;

grant select on future tables in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_ro;

grant select on all tables in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_ro;

grant select on future views in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_ro;

grant select on all views in database marts_{{env_suffix}}
    to role ar_marts_{{env_suffix}}_ro;


-- =====================================================================
-- Functional Roles
-- =====================================================================

-- Data Engineer
define role fr_data_engineer_{{env_suffix}};
grant role fr_data_engineer_{{env_suffix}} to role securityadmin;

grant usage on warehouse compute_wh_{{env_suffix}}
    to role fr_data_engineer_{{env_suffix}};

grant usage on warehouse bi_wh_{{env_suffix}}
    to role fr_data_engineer_{{env_suffix}};

grant role ar_raw_{{env_suffix}}_rw
    to role fr_data_engineer_{{env_suffix}};

grant role ar_staging_{{env_suffix}}_rw
    to role fr_data_engineer_{{env_suffix}};

grant role ar_intermediate_{{env_suffix}}_rw
    to role fr_data_engineer_{{env_suffix}};

grant role ar_marts_{{env_suffix}}_rw
    to role fr_data_engineer_{{env_suffix}};


-- Data Analyst
define role fr_data_analyst_{{env_suffix}};
grant role fr_data_analyst_{{env_suffix}} to role securityadmin;

grant usage on warehouse compute_wh_{{env_suffix}}
    to role fr_data_analyst_{{env_suffix}};

grant usage on warehouse bi_wh_{{env_suffix}}
    to role fr_data_analyst_{{env_suffix}};

grant role ar_marts_{{env_suffix}}_rw
    to role fr_data_analyst_{{env_suffix}};

grant role ar_staging_{{env_suffix}}_ro
    to role fr_data_analyst_{{env_suffix}};

grant role ar_intermediate_{{env_suffix}}_ro
    to role fr_data_analyst_{{env_suffix}};


-- =====================================================================
-- data_loader_{{env_suffix}} - ingestion service
-- =====================================================================

define role data_loader_{{env_suffix}};
grant role data_loader_{{env_suffix}} to role securityadmin;

grant usage on warehouse compute_wh_{{env_suffix}}
    to role data_loader_{{env_suffix}};

grant usage on integration {{storage_integration}}
    to role data_loader_{{env_suffix}};

grant usage on database raw_{{env_suffix}}
    to role data_loader_{{env_suffix}};

-- Loop through raw source systems and provide access to external stages
{% for source in source_systems %}
    {% set source_name = source.name | upper %}

    grant usage
        on stage raw_{{env_suffix}}.{{source_name}}.external_{{source_name}}
        to role data_loader_{{env_suffix}};
{% endfor %}

-- Required for incremental loading / merge operations
grant create schema
    on database raw_{{env_suffix}}
    to role data_loader_{{env_suffix}};

grant usage, monitor
    on all schemas in database raw_{{env_suffix}}
    to role data_loader_{{env_suffix}};

grant usage, monitor
    on future schemas in database raw_{{env_suffix}}
    to role data_loader_{{env_suffix}};

grant create table
    on all schemas in database raw_{{env_suffix}}
    to role data_loader_{{env_suffix}};

grant create table
    on future schemas in database raw_{{env_suffix}}
    to role data_loader_{{env_suffix}};

grant select, insert, update, delete, truncate, references
    on all tables in database raw_{{env_suffix}}
    to role data_loader_{{env_suffix}};

grant select, insert, update, delete, truncate, references
    on future tables in database raw_{{env_suffix}}
    to role data_loader_{{env_suffix}};


-- =====================================================================
-- dbt_transform_{{env_suffix}} - transformation service
-- =====================================================================

define role dbt_transform_{{env_suffix}};
grant role dbt_transform_{{env_suffix}} to role securityadmin;

grant usage on warehouse compute_wh_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant usage on database raw_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant usage on database staging_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant usage on database intermediate_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant usage on database marts_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

-- Read access to raw layer
grant usage, monitor
    on all schemas in database raw_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant usage, monitor
    on future schemas in database raw_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant select
    on all tables in database raw_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant select
    on future tables in database raw_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant select
    on all views in database raw_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant select
    on future views in database raw_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

-- Staging
grant usage, monitor, create table, create view, create stage
    on all schemas in database staging_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant usage, monitor, create table, create view, create stage
    on future schemas in database staging_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant insert, update, delete, truncate, select, references
    on all tables in database staging_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant insert, update, delete, truncate, select, references
    on future tables in database staging_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant select, references
    on all views in database staging_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant select, references
    on future views in database staging_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

-- Intermediate
grant usage, monitor, create table, create view, create stage
    on all schemas in database intermediate_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant usage, monitor, create table, create view, create stage
    on future schemas in database intermediate_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant insert, update, delete, truncate, select, references
    on all tables in database intermediate_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant insert, update, delete, truncate, select, references
    on future tables in database intermediate_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant select, references
    on all views in database intermediate_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant select, references
    on future views in database intermediate_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

-- Marts
grant usage, monitor, create table, create view, create stage
    on all schemas in database marts_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant usage, monitor, create table, create view, create stage
    on future schemas in database marts_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant insert, update, delete, truncate, select, references
    on all tables in database marts_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant insert, update, delete, truncate, select, references
    on future tables in database marts_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant select, references
    on all views in database marts_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};

grant select, references
    on future views in database marts_{{env_suffix}}
    to role dbt_transform_{{env_suffix}};


-- =====================================================================
-- bi_reader_{{env_suffix}} - BI reporting service
-- =====================================================================

define role bi_reader_{{env_suffix}};
grant role bi_reader_{{env_suffix}} to role securityadmin;

grant usage on warehouse bi_wh_{{env_suffix}}
    to role bi_reader_{{env_suffix}};

grant usage on warehouse compute_wh_{{env_suffix}}
    to role bi_reader_{{env_suffix}};

grant usage on database marts_{{env_suffix}}
    to role bi_reader_{{env_suffix}};

grant usage on all schemas in database marts_{{env_suffix}}
    to role bi_reader_{{env_suffix}};

grant usage on future schemas in database marts_{{env_suffix}}
    to role bi_reader_{{env_suffix}};

grant select on all tables in database marts_{{env_suffix}}
    to role bi_reader_{{env_suffix}};

grant select on future tables in database marts_{{env_suffix}}
    to role bi_reader_{{env_suffix}};

grant select on all views in database marts_{{env_suffix}}
    to role bi_reader_{{env_suffix}};

grant select on future views in database marts_{{env_suffix}}
    to role bi_reader_{{env_suffix}};
