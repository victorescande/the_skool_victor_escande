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


-- e) Antal AVSLAGNA ansökningar per utbildningsnamn inom Data/IT


-- f) Antal BEVILJADE ansökningar per utbildningsanordnare administrativ enhet & utbildningsnamn, inom Data/IT


-- g) Topp 5 län efter antal beviljade ansökningar


-- h) Andel distans och andel bundna utbildningar inom respektive utbildningsområde


-- i) Antal utbildningar som innehåller ordet AI

