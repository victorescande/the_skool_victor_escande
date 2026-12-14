# The Skool – analys av MYH:s beslut, ansökningsomgång 2025

Analys av Myndigheten för yrkeshögskolans beslut om YH-program (ansökningsomgång 2025) med DuckDB och SQL, för att hjälpa utbildningsanordnaren **The Skool** att fatta datadrivna beslut om vilka utbildningar de ska söka för.

## Data

- Källa: MYH – *Resultat ansökningsomgång 2025* (Tabell 3, bonus även Tabell 4)
- Filen ligger i `data/` och läses in med DuckDB:s `read_xlsx()`

## Struktur

```
├── data/                  # xlsx från MYH
├── sql/
│   ├── 00_ingest.sql      # Uppgift 0 – inläsning
│   ├── 01_eda.sql         # Uppgift 1 – grundläggande EDA
│   └── 02_data_driven.sql # Uppgift 2 – egna frågor
├── python/                # Uppgift 3 – bonus (Python + DuckDB)
├── slides/                # presentation (pdf)
└── assets/screenshots/    # bilder till README
```

## Kör så här

```bash
duckdb the_skool.duckdb < sql/00_ingest.sql
duckdb -ui the_skool.duckdb
```

## Uppgift 1 – Grundläggande EDA

<!-- Kort text + screenshot per intressant resultat -->

## Uppgift 2 – Datadrivna beslut

| Fråga | Teknik | Varför intressant för The Skool |
| ----- | ------ | ------------------------------- |
|       | window function |                        |
|       | set operation   |                        |
|       | regex           |                        |

## Uppgift 3 – Bonus: Python + DuckDB

<!-- Hur Tabell 3 och 4 kopplades ihop + svar på de tre frågorna -->

## Presentation och video

- Slides: [slides/](slides/)
- Video: <!-- länk -->

## LLM-användning

| Var | Vad LLM användes till |
| --- | --------------------- |
| Projektstruktur, `.gitignore`, README-mall | Genererat med Claude som startpunkt |
| `sql/00_ingest.sql` | Claude granskade Excel-filen och tog fram range, kolumnnamn, TRIM och ignore_errors |
| Uppgift 1–3 | Claude som bollplank: idéer, vilka kolumner som behövs och vilka fällor det finns i datan. Själva queries skrivna av mig. vissa frågor så gav claude "svaret men med flera luckor så jag behövde fylla i själv. ingen fråga gv claude svaret till helt. |

uppgift 2 fråga 3. claude hjälpa mig med den frågan och jämnförelsen med andra kategorier och var ursprungs iden till frågan
