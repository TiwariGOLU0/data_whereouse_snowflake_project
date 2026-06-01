{# {% set congigs = [
    {
        "table" : {{ ref('silver_bookings') }},
        "columns" : "SILVER_bookings.* EXCLUDE (LISTING_ID)",
        "alias" : "SILVER_bookings"
    },
    {
        "table" : "AIRBNB.SILVER.SILVER_LISTINGS",
        "columns" : "SILVER_listings.listing_id,SILVER_listings.PROPERTY_TYPE, SILVER_listings.ROOM_TYPE,SILVER_listings.city,SILVER_listings.country,SILVER_listings.accommodates,SILVER_listings.price_per_night",
        "alias" : "SILVER_listings",
        "join_condition" : "SILVER_bookings.listing_id = SILVER_listings.listing_id"
    },
    {
        "table" : "AIRBNB.SILVER.SILVER_HOSTS",
        "columns" : "SILVER_hosts.host_id,SILVER_hosts.HOST_NAME, SILVER_hosts.HOST_SINCE, SILVER_hosts.response_rate,SILVER_hosts.IS_SUPERHOST,SILVER_hosts.created_at as host_Created_at",
        "alias" : "SILVER_hosts",
        "join_condition" : "SILVER_listings.host_id = SILVER_hosts.host_id"
    }
] %}

SELECT
    {% for config in congigs %}
        {{ config['columns'] }}{% if not loop.last %},{% endif %}
    {% endfor %}
FROM
    {% for config in congigs %}
        {% if loop.first %}
            {{ config['table'] }} AS {{ config['alias'] }}
        {% else %}
            LEFT JOIN {{ config['table'] }} AS {{ config['alias'] }}
            ON {{ config['join_condition'] }}
        {% endif %}
    {% endfor %} #}



    {% set configs = [
    {
        "model" : "silver_bookings",
        "columns" : "SILVER_bookings.* EXCLUDE (LISTING_ID)",
        "alias" : "SILVER_bookings"
    },
    {
        "model" : "silver_listings",
        "columns" : "SILVER_listings.listing_id,SILVER_listings.PROPERTY_TYPE,SILVER_listings.ROOM_TYPE,SILVER_listings.city,SILVER_listings.country,SILVER_listings.accommodates,SILVER_listings.price_per_night",
        "alias" : "SILVER_listings",
        "join_condition" : "SILVER_bookings.listing_id = SILVER_listings.listing_id"
    },
    {
        "model" : "silver_hosts",
        "columns" : "SILVER_hosts.HOST_ID, SILVER_hosts.HOST_NAME, SILVER_hosts.HOST_SINCE, SILVER_hosts.IS_SUPERHOST, SILVER_hosts.RESPONSE_RATE, SILVER_hosts.RESPONSE_RATE_QUALITY, SILVER_hosts.CREATED_AT as host_created_at",
        "alias" : "SILVER_hosts",
        "join_condition" : "SILVER_listings.host_id = SILVER_hosts.host_id"
    }
] %}

SELECT
    {% for config in configs %}
        {{ config['columns'] }}{% if not loop.last %},{% endif %}
    {% endfor %}
FROM
    {% for config in configs %}
        {% if loop.first %}
            {{ ref(config['model']) }} AS {{ config['alias'] }}
        {% else %}
            LEFT JOIN {{ ref(config['model']) }} AS {{ config['alias'] }}
            ON {{ config['join_condition'] }}
        {% endif %}
    {% endfor %}