-- =====================================================================
-- Warehouses
-- =====================================================================

define warehouse compute_wh_{{env_suffix}} with
    warehouse_type = 'STANDARD'
    generation = '2'
    warehouse_size = '{{wh_size}}'
    max_cluster_count = 1
    min_cluster_count = 1
    scaling_policy = STANDARD
    auto_suspend = 60
    auto_resume = TRUE
    ;

define warehouse bi_wh_{{env_suffix}} with
    warehouse_type = 'STANDARD'
    generation = '2'
    warehouse_size = '{{wh_size}}'
    max_cluster_count = 1
    min_cluster_count = 1
    scaling_policy = STANDARD
    auto_suspend = 60
    auto_resume = TRUE
    ;
