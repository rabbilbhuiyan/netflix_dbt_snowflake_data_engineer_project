{{
    config(materialized = 'table')
}}

WITH raw_tags AS (
    SELECT * FROM MOVIELENS.RAW.RAW_TAGS
)
SELECT 
    userId AS user_id,
    movieID AS movie_id,
    tag,
    to_timestamp_LTZ(timestamp) AS tag_timestamp
FROM raw_tags