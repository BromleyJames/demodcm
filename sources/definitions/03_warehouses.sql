-- =====================================================================
-- Warehouses
-- =====================================================================

define warehouse compute_wh_{{env_suffix}} with
    warehouse_type = 'STANDARD'
    generation = '2'
    warehouse_size = '{{wh_size}}'
    auto_suspend = 60
    auto_resume = TRUE
    ;

define warehouse bi_wh_{{env_suffix}} with
    warehouse_type = 'STANDARD'
    generation = '2'
    warehouse_size = '{{wh_size}}'
    auto_suspend = 60
    auto_resume = TRUE
    ;