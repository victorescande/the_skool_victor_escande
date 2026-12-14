-- Uppgift 1 - Grundläggande EDA
-- Kör: duckdb the_skool.duckdb < sql/01_eda.sql   (eller klistra in en fråga i taget i duckdb -ui)


-- a) Antal ansökningar per utbildningsområde, sorterat på flest ansökningar
    SELECT education_area, COUNT(*) AS n_applications
    FROM applications
    GROUP BY education_area
    ORDER BY n_applications DESC;

-- b) Antal BEVILJADE ansökningar per utbildningsområde
            the_skool D SELECT education_area, COUNT(*) AS n_granted
            FROM applications
            WHERE decision  = 'Beviljad'
            GROUP BY education_area
            ORDER BY n_granted DESC;

-- c) Antal AVSLAGNA ansökningar per utbildningsområde
 SELECT education_area, COUNT(*) AS not_granted
            FROM applications
            WHERE decision  = 'Avslag'
            GROUP BY education_area
            ORDER BY not_granted DESC;

-- d) Antal BEVILJADE ansökningar per utbildningsnamn inom Data/IT
D SELECT program_name, COUNT(*) AS n_granted
            FROM applications
            WHERE decision = 'Beviljad'
              AND education_area = 'Data/IT'
            GROUP BY program_name
            ORDER BY n_granted DESC;

-- e) Antal AVSLAGNA ansökningar per utbildningsnamn inom Data/IT
         SELECT program_name, COUNT(*) AS not_granted
            FROM applications
            WHERE decision = 'Avslag'
              AND education_area = 'Data/IT'
            GROUP BY program_name
            ORDER BY not_granted DESC;

-- f) Antal BEVILJADE ansökningar per utbildningsanordnare administrativ enhet & utbildningsnamn, inom Data/IT
    D SELECT provider, program_name, COUNT(*) AS n_granted
            FROM applications
            WHERE decision = 'Beviljad'
              AND education_area = 'Data/IT'
            GROUP BY provider, program_name
            ORDER BY n_granted DESC;

-- g) Topp 5 län efter antal beviljade ansökningar
 SELECT county, COUNT(*) AS n_granted
            FROM applications
            WHERE decision = 'Beviljad'
              AND county <> 'Flera kommuner'
            GROUP BY county
            ORDER BY n_granted DESC
            LIMIT 5;

-- h) Andel distans och andel bundna utbildningar inom respektive utbildningsområde
SELECT education_area,
                   ROUND(100.0 * COUNT(*) FILTER (WHERE study_form = 'Distans') / COUNT(*), 1) AS pct_distance,
                   ROUND(100.0 * COUNT(*) FILTER (WHERE study_form = 'Bunden') / COUNT(*), 1) AS pct_campus
            FROM applications
            GROUP BY education_area
            ORDER BY pct_distance DESC;

-- i) Antal utbildningar som innehåller ordet AI
D SELECT COUNT(DISTINCT program_name) AS n_ai_programs
            FROM applications
            WHERE program_name LIKE '%AI%';
