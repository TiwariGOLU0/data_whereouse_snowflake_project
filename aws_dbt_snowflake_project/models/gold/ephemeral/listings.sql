
{{
  config(
    materialized = 'ephemeral'
    )
}}

with listings as 
(
    SELECT
        listing_id,
        PROPERTY_TYPE,
        ROOM_TYPE,
        city,
        country,
        accommodates,
        price_per_night,
        created_at
    from 
        {{ ref('obt') }}
)

select * from listings