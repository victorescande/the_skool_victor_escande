-- Uppgift 0 - läs in MYH:s resultat för ansökningsomgång 2025 till DuckDB
-- Kör från repots rot:  duckdb the_skool.duckdb < sql/00_ingest.sql
--
-- Källa: https://www.myh.se/yrkeshogskolan/resultat-ansokningsomgangar/resultat-for-program
-- I Excel-filen ligger rubrikraden på rad 7 (rad 1-6 är titel och fotnoter).
-- Kolumnerna döps om till engelska snake_case-namn så att man slipper citattecken i SQL.
-- TRIM: 114 utbildningsnamn har mellanslag före/efter i originaldatan.
-- ignore_errors: "SeQF nivå" är tom text för 17 utbildningar utan examen -> blir NULL.

INSTALL excel;
LOAD excel;

-- Tabell 3: alla ansökningar, en rad per ansökan (1 184 rader)
CREATE OR REPLACE TABLE applications AS
SELECT
    "Utbildningsområde"                         AS education_area,
    "SUN5 inriktning"                           AS sun5_code,
    "SUN5 inriktning namn"                      AS sun5_name,
    TRIM("Utbildningsnamn")                     AS program_name,
    "Beslut"                                    AS decision,
    "Diarienummer"                              AS case_number,
    "Flera kommuner"                            AS multiple_municipalities,
    "Antal kommuner"                            AS num_municipalities,
    "Län"                                       AS county,
    "Kommun"                                    AS municipality,
    "YH-poäng"                                  AS yh_credits,
    "Studieform"                                AS study_form,
    "Studietakt %"                              AS study_pace_pct,
    "Examenstyp"                                AS degree_type,
    "SeQF nivå"                                 AS seqf_level,
    "Smalt yrkesområde"                         AS narrow_field,
    "Utbildningsanordnare administrativ enhet"  AS provider,
    "Huvudmannatyp"                             AS provider_type,
    "Sökta utbildningsomgångar"                 AS applied_rounds,
    "Beviljade utbildningsomgångar"             AS granted_rounds,
    "Sökta platser per utbildningsomgång"       AS applied_seats_per_round,
    "Sökta platser totalt"                      AS applied_seats_total,
    "Beviljade platser totalt"                  AS granted_seats_total
FROM read_xlsx(
    'data/resultat-ansokningsomgang-2025.xlsx',
    sheet = 'Tabell 3',
    range = 'A7:AB1191',
    header = true,
    ignore_errors = true
);

-- Tabell 4: ansökningar som gäller flera kommuner, en rad per kommun (836 rader)
CREATE OR REPLACE TABLE application_municipalities AS
SELECT
    "Utbildningsområde"     AS education_area,
    "SUN5 inriktning"       AS sun5_code,
    "SUN5 inriktning namn"  AS sun5_name,
    TRIM("Utbildningsnamn") AS program_name,
    "Beslut"                AS decision,
    "Diarienummer"          AS case_number,
    "Län"                   AS county,
    "Kommun"                AS municipality,
    "Antal kommuner"        AS num_municipalities
FROM read_xlsx(
    'data/resultat-ansokningsomgang-2025.xlsx',
    sheet = 'Tabell 4',
    range = 'A7:I843',
    header = true
);

-- kontroll: ska ge 1184 och 836
SELECT 'applications' AS table_name, COUNT(*) AS n_rows FROM applications
UNION ALL
SELECT 'application_municipalities', COUNT(*) FROM application_municipalities;
