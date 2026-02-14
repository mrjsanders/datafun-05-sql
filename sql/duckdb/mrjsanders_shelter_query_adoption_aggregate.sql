-- sql/duckdb/mrjsanders_shelter_query_adoption_aggregate.sql
-- ============================================================
-- PURPOSE
-- ============================================================
-- Summarize overall adoption activity across ALL shelters.
--
-- This query answers:
-- - "How many adoptions occurred per animal type?"
-- - "Which animal type has the highest adoption count?"
--
-- WHY:
-- - Establishes system-wide performance
-- - Provides a baseline before breaking results down by shelter
-- - Helps answer:
--   "Is overall performance up or down?"

SELECT
    animal_type,
    COUNT(*) AS adoption_count
FROM adoption
GROUP BY animal_type
ORDER BY adoption_count DESC;
