--Burn Rate can never be more than avg revenue.
SELECT *
FROM {{ ref('startup_metrics') }}
WHERE avg_burn_rate > avg_revenue