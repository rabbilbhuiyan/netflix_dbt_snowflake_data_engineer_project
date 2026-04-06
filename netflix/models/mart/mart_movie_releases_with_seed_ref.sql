{{
    config(materialized='table')
}}

WITH increment_fact_ratings AS(
    SELECT * FROM {{ ref('increment_fact_ratings') }}
), 
seed_dates AS (
    SELECT * FROM {{ ref('seed_movies_release_dates')}}
)

SELECT 
    f.*,
    CASE
        WHEN d.release_date IS NULL THEN 'unknow'
        ELSE 'known'
    END AS releas_info_available

FROM increment_fact_ratings f
LEFT JOIN seed_dates d
ON f.user_id = d.user_id

