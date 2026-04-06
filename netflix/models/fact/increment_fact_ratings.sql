{{
    config (
        materialized = 'incremental',
        on_schema_change ='fail'
    )
}}
-- this config will override any config we created earlier in project.yml file
WITH src_ratings AS (
    SELECT * FROM {{ ref('src_ratings') }}
)

SELECT 
    user_id,
    rating,
    rating_timestamp
FROM src_ratings
WHERE rating IS NOT NULL

{% if is_incremental() %}
    AND rating_timestamp > (SELECT MAX(rating_timestamp) FROM {{ this }})
{% endif %}

-- src_ratings (base or source table) = 5pm --> 6pm
-- fact_ratings (fact table) = 5 pm
-- this = fact_table
-- if 6 > 5 and rating is not null, then condition is met and new update will be added incrementally