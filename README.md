# IPL 2025 vs 2026: SQL Case Study

A MySQL analysis comparing the 2025 and 2026 IPL seasons: batting, bowling, toss, chasing and venues.

## Key findings
- **Sixes up 28%:** the top 10 batters hit 281 sixes in 2025 and 359 in 2026, while fours stayed flat (604 vs 601). Their average strike rate rose from 159.6 to 176.1.
- **Toss edge faded:** toss winners won 43 of 70 decided matches in 2025 (61.4%) and 37 of 72 in 2026 (51.4%).
- **Chasing took over:** chasing sides won 52.9% of matches in 2025 and 62.5% in 2026.
- **Bowling got costlier:** the top 10 bowlers took 217 wickets in 2026 (200 in 2025), but their average economy rose from 8.52 to 9.17.
- **Venues swung:** Delhi's average first innings fell from 205.8 to 171.6, and Wankhede's rose from 175.0 to 219.7.
- **Repeat performers:** six batters were in the top 10 in both seasons. Sai Sudharsan led their combined runs with 1,481.

## Repository structure
```
├── data/        CSV tables (players, matches, summaries) + README_data_sources.csv
├── sql/         ipl_2025_2026_queries.sql
├── presentation/  IPL_2025_vs_2026.pdf  (LinkedIn carousel)
└── screenshots/ query outputs
```

## Tables
| Table | File | Rows |
|---|---|---|
| batsmen_2025 | 2025_Batsmen.csv | 20 |
| batsmen_2026 | 2026_Batsmen.csv | 16 |
| bowlers_2025 | 2025_Bowlers.csv | 10 |
| bowlers_2026 | 2026_Bowlers.csv | 17 |
| matches | matches_2025_2026.csv | 148 |

## SQL concepts used
Aggregation (SUM, AVG, COUNT, GROUP BY), filtering (WHERE, HAVING, ORDER BY, LIMIT), UNION ALL, joins, subqueries, CTEs, CASE expressions and conditional aggregation.

## How to run
1. Create a database and import each CSV as the table name above (set `season` in `matches` as VARCHAR).
2. Run `sql/ipl_2025_2026_queries.sql` (MySQL 8+ for CTEs).

## Limitations
- Player tables come from public season leaderboards that list only 10–20 players per season, so comparisons use the top 10 of each season.
- Toss, chase and venue figures count decided matches only (no results and ties excluded). Venues need 4 or more decided matches.
- Player stats were collected from CricTracker, Business Standard and myKhel; match data comes from a Kaggle IPL matches dataset (2008–2026).

## Author
ARPAN BANERJEE · https://www.linkedin.com/in/arpanbanerjee36/ · abbanerjee4@gmail.com
