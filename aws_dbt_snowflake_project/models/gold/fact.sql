{% set configs = [
    {
        "model" : "obt",
        "columns" : "gold_obt.booking_id,gold_obt.listing_id,gold_obt.host_id,gold_obt.service_fee,gold_obt.cleaning_fee,gold_obt.accommodates,gold_obt.price_per_night,gold_obt.response_rate",
        "alias" : "gold_obt"
    },
    {
        "model" : "listings",
        "columns" : "",
        "alias" : "dim_listings",
        "join_condition" : "gold_obt.listing_id = dim_listings.listing_id"
    },
    {
        "model" : "dim_hosts",
        "columns" : "",
        "alias" : "dim_hosts",
        "join_condition" : "gold_obt.host_id = dim_hosts.host_id"
    }
] %}



SELECT
        {{ configs[0]['columns'] }}
    

FROM
    {% for config in configs %}
        {% if loop.first %}
            {{ ref(config['model']) }} AS {{ config['alias'] }}
        {% else %}
            LEFT JOIN {{ ref(config['model']) }} AS {{ config['alias'] }}
            ON {{ config['join_condition'] }}
        {% endif %}
    {% endfor %}