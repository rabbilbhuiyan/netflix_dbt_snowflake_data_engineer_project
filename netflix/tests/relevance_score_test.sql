SELECT
    movie_Id,
    tag_id,
    relevance_score
FROM {{ ref('fact_genome_scores') }}
WHERE relevance_score <= 0

-- using macro 
--{{ no_nulls_in_columns(ref('fact_genome_scores'))}}