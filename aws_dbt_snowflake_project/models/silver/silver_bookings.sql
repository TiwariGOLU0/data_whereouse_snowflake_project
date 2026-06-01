{{
  config(
    materialized = 'incremental',
    unique_key ='booking_id'
    )
}}

select 
    booking_id,
    listing_id,
    booking_date,
    {{multiply('nights_booked', 'booking_amount',2)}} as total_booked_peice,
    booking_status,
    service_fee,
    cleaning_fee,
    created_at
from 
    {{ ref('bronze_bookings') }}