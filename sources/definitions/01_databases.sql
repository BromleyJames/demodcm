-- =====================================================================
-- Raw
-- =====================================================================

define database raw_{{env_suffix}}
    comment = 'The raw database for loading data from external sources'
    data_retention_time_in_days = {{time_travel_days}};

grant usage on database raw_{{env_suffix}} to role {{project_owner_role}};

-- Loop through raw source systems to dynamically create schemas and external stages
{% for source in source_systems %}
    {% set source_name = source.name | upper %}

    define schema raw_{{env_suffix}}.{{source_name}};

    grant usage on schema raw_{{env_suffix}}.{{source_name}} to role {{project_owner_role}};

    -- define stage raw_{{env_suffix}}.{{source_name}}.external_{{source_name}}
    --     url = '{{stage_base_url}}/{{source.name}}/'
    --     storage_integration = {{storage_integration}};
{% endfor %}


-- =====================================================================
-- Staging
-- =====================================================================

define database staging_{{env_suffix}}
    comment = 'The staging database for lightly transformed source-aligned tables'
    data_retention_time_in_days = {{time_travel_days}};

grant usage on database staging_{{env_suffix}} to role {{project_owner_role}};

-- Loop through staging source systems to dynamically create schemas
{% for source in source_systems %}
    {% set source_name = source.name | upper %}

    define schema staging_{{env_suffix}}.{{source_name}};

    grant usage on schema staging_{{env_suffix}}.{{source_name}} to role {{project_owner_role}};
{% endfor %}


-- =====================================================================
-- Intermediate
-- =====================================================================

define database intermediate_{{env_suffix}}
    comment = 'Intermediate data layer, e.g. for dimensional data modelling';

grant usage on database intermediate_{{env_suffix}} to role {{project_owner_role}};

define schema intermediate_{{env_suffix}}.common;
define schema intermediate_{{env_suffix}}.finance;
define schema intermediate_{{env_suffix}}.operations;


grant usage on schema intermediate_{{env_suffix}}.common to role {{project_owner_role}};
grant usage on schema intermediate_{{env_suffix}}.finance to role {{project_owner_role}};
grant usage on schema intermediate_{{env_suffix}}.operations to role {{project_owner_role}};



-- =====================================================================
-- Marts
-- =====================================================================

define database marts_{{env_suffix}}
    comment = 'Consumption layer for final BI reporting';

grant usage on database marts_{{env_suffix}} to role {{project_owner_role}};

define schema marts_{{env_suffix}}.finance
    comment = 'Finance data mart schema';

define schema marts_{{env_suffix}}.operations
    comment = 'Operations data mart schema';

define schema marts_{{env_suffix}}.common
    comment = 'Common data mart schema';

grant usage on schema marts_{{env_suffix}}.finance to role {{project_owner_role}};
grant usage on schema marts_{{env_suffix}}.operations to role {{project_owner_role}};
grant usage on schema marts_{{env_suffix}}.common to role {{project_owner_role}};


-- =====================================================================
-- Sandbox
-- =====================================================================
{% if env_suffix == 'DEV' %}
    define database sandbox_{{env_suffix}};

    grant usage on database sandbox_{{env_suffix}} to role {{project_owner_role}};

    {% for user in sandbox_users %}
        {% set username = user.username | upper %}

        define schema sandbox_{{env_suffix}}.{{username}};

        grant usage on schema sandbox_{{env_suffix}}.{{username}} to role {{project_owner_role}};

        define role sandbox_role_{{username}}_{{env_suffix}};
        grant role sandbox_role_{{username}}_{{env_suffix}} to role securityadmin;

        grant usage on warehouse compute_wh_{{env_suffix}} to role sandbox_role_{{username}}_{{env_suffix}};
        grant usage on database sandbox_{{env_suffix}} to role sandbox_role_{{username}}_{{env_suffix}};

        -- DCM cannot manage ownership here, so grant explicit privileges
        grant all privileges on schema sandbox_{{env_suffix}}.{{username}} to role sandbox_role_{{username}}_{{env_suffix}};
        grant all privileges on all tables in schema sandbox_{{env_suffix}}.{{username}} to role sandbox_role_{{username}}_{{env_suffix}};
        grant all privileges on future tables in schema sandbox_{{env_suffix}}.{{username}} to role sandbox_role_{{username}}_{{env_suffix}};

        grant role sandbox_role_{{username}}_{{env_suffix}} to user {{username}};

        -- Read access to the environment raw layer
        grant usage on database raw_{{env_suffix}} to role sandbox_role_{{username}}_{{env_suffix}};

        grant usage on all schemas in database raw_{{env_suffix}} to role sandbox_role_{{username}}_{{env_suffix}};
        grant usage on future schemas in database raw_{{env_suffix}} to role sandbox_role_{{username}}_{{env_suffix}};

        grant select on all tables in database raw_{{env_suffix}} to role sandbox_role_{{username}}_{{env_suffix}};
        grant select on all views in database raw_{{env_suffix}} to role sandbox_role_{{username}}_{{env_suffix}};

        grant select on future tables in database raw_{{env_suffix}} to role sandbox_role_{{username}}_{{env_suffix}};
        grant select on future views in database raw_{{env_suffix}} to role sandbox_role_{{username}}_{{env_suffix}};
    {% endfor %}
{% endif %}


-- STUG
-- {% if env_suffix == 'PROD' %}
-- define database stug;
-- {% endif %}