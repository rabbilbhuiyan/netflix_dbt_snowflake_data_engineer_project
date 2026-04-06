-- change the file from view to table : for checking if incremental works, as in views new data insertion is not allowed
{{ config(materialized= 'table')}}

WITH raw_ratings AS (
    SELECT * FROM MOVIELENS.RAW.RAW_RATINGS
)
SELECT 
    userId AS user_id,
    rating,
    to_timestamp_LTZ(timestamp) AS rating_timestamp
FROM raw_ratings