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


-- Fråga 2 (set operation): Vilka Data/IT-utbildningar har både beviljats och avslagits?
-- Varför intressant för The Skool: visar att samma utbildning kan få ja hos en skola och nej hos en annan.
SELECT program_name
FROM applications
WHERE education_area = 'Data/IT' AND decision = 'Beviljad'
INTERSECT
SELECT program_name
FROM applications
WHERE education_area = 'Data/IT' AND decision = 'Avslag'
ORDER BY program_name;


-- Resultat: DEt finns 16 utbildningar som både har fått avslag och beviljats, vilket pekar på att kvalite har betydesle när man ansöker. Dock tar inte in om samma utbilding stavas på lite olika sätt


-- Fråga 3 (regex): Har Data/IT-utbildningar inom säkerhet större chans att bli beviljade?
-- Varför intressant för The Skool: visar vilken sorts Data/IT-utbildning som har bäst chans att få ja.
SELECT COUNT(*) AS n_applications,
       COUNT(*) FILTER (WHERE decision = 'Beviljad') AS n_granted,
       ROUND(100.0 * COUNT(*) FILTER (WHERE decision = 'Beviljad') / COUNT(*), 1) AS pct_granted
FROM applications
WHERE education_area = 'Data/IT'
  AND regexp_matches(program_name, '(?i)(säkerhet|security|cyber)');


-- Resultat: säkerhetsutbildningar beviljas i 25 % av fallen (8 av 32), jämfört med 14.1 % för hela Data/IT.
-- Samma fråga med mönstret '(?i)(\bAI\b|maskininlärning)' ger bara 3.3 % (1 av 30).
-- Slutsats: The Skool bör satsa på säkerhet snarare än AI.