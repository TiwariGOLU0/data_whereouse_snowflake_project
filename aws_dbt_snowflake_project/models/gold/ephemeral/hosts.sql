{{
  config(
    materialized = 'ephemeral'
    )
}}


with hosts as 
(
    SELECT
        host_id,
        host_name,
        host_since,
        is_superhost,
        response_rate,
        created_at

    from 
        {{ ref('obt') }}
)

select * from hosts