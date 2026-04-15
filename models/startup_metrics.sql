{{ config(materialized='table') }}

SELECT
    sector,
    COUNT(*) AS total_startups,
    AVG(revenue_million) AS avg_revenue,
    AVG(burn_rate_million) AS avg_burn_rate
FROM {{ source('startup_src', 'startup_silver') }}
GROUP BY sector