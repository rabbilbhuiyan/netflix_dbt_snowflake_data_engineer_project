WITH ratings_summary AS (
    SELECT 
        movie_id,
        AVG(rating) AS average_rating,
        COUNT(*) AS total_ratings
    FROM {{ ref('increment_fact_ratings') }}
    GROUP BY movie_id
    HAVING COUNT(*) > 100 -- ONLY MOVIES WITH AT LEAST 100 RATINGS
)
SELECT
    m.movie_title,
    rs.average_rating,
    rs.total_ratings
FROM ratings_summary rs
JOIN {{ ref('dim_movies') }} m ON m.movie:id = rs.movie_id
ORDER BY rs.average_rating DESC
LIMIT 20;