{{
  config(
    materialized = 'incremental',
    unique_key ='host_id'
    )
}}

select 
    host_id,
    replace(host_name, ' ', '_') as host_name,
    host_since as host_since,
    is_superhost as is_superhost,
    response_rate as response_rate,
    case 
        when response_rate > 95 then 'VERY_GOOD'
        when response_rate > 85 THEN 'GOOD'
        when response_rate > 60 THEN 'FAIR'
        ELSE 'POOR'
        END AS response_rate_quality,
        created_at

    from
        {{ ref('bronze_hosts') }}
