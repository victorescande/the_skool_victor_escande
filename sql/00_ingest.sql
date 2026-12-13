-- Uppgift 0 - läs in Tabell 3 till DuckDB
-- Kör från repots rot:  duckdb the_skool.duckdb < sql/00_ingest.sql

INSTALL excel;
LOAD excel;

-- TODO: byt filnamn, och justera range så att läsningen börjar på rubrikraden
--       (öppna xlsx-filen och kolla vilken rad kolumnnamnen står på)
CREATE OR REPLACE TABLE applications AS
SELECT *
FROM read_xlsx(
    'data/FILNAMN.xlsx',
    sheet = 'Tabell 3',
    range = 'A1:Z10000',
    header = true
);

-- kontroll
DESCRIBE applications;
SELECT COUNT(*) AS n_rows FROM applications;
