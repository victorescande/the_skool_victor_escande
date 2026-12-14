-- Uppgift 2 - Datadrivna beslut
-- Tre egna frågor, en teknik per fråga: window function, set operation, regex


-- Fråga 1 (window function): Vilka utbildningsområden har störst chans att bli beviljade?
-- Varför intressant för The Skool: visar var det är störst chans att få sin ansökan beviljad.
SELECT education_area,
       ROUND(100.0 * COUNT(*) FILTER (WHERE decision = 'Beviljad') / COUNT(*), 1) AS pct_granted,
       RANK() OVER (ORDER BY pct_granted DESC) AS rank_granted
FROM applications
GROUP BY education_area
ORDER BY rank_granted;

-- Resultat: Data/IT har lägst andel beviljade av alla områden 14.1 - 14.


-- Fråga 2 (set operation):
-- Varför intressant för The Skool:


-- Fråga 3 (regex):
-- Varför intressant för The Skool:

