{{
  config(
    severity = 'warn',
    )
}}


select 
    2
FROM 
    {{ source('staging', 'hosts') }}
where
    response_rate > 40