-- IPL 2025 vs 2026 (MySQL). Tables: batsmen_2025, batsmen_2026, bowlers_2025, bowlers_2026
-- Comparisons use the top 10 of each season so both seasons match.
-- Q1 Top-10 batting totals per season
SELECT '2025' AS season, SUM(Runs) runs, SUM(Sixs) sixes, SUM(Fours) fours, ROUND(AVG(SR),1) avg_sr
FROM (SELECT * FROM batsmen_2025 ORDER BY Runs DESC LIMIT 10) t
UNION ALL
SELECT '2026', SUM(Runs), SUM(Sixs), SUM(Fours), ROUND(AVG(SR),1)
FROM (SELECT * FROM batsmen_2026 ORDER BY Runs DESC LIMIT 10) t;
-- Q2 Batters in the top 10 of both seasons, with combined runs
SELECT Player, SUM(Runs) AS combined_runs FROM (
  SELECT Player, Runs FROM (SELECT * FROM batsmen_2025 ORDER BY Runs DESC LIMIT 10) a
  UNION ALL
  SELECT Player, Runs FROM (SELECT * FROM batsmen_2026 ORDER BY Runs DESC LIMIT 10) b) x
GROUP BY Player HAVING COUNT(*) = 2 ORDER BY combined_runs DESC;
-- Q3 Team presence in the top 10 (batters, 2026)
SELECT Team, COUNT(*) AS batters FROM (SELECT * FROM batsmen_2026 ORDER BY Runs DESC LIMIT 10) t GROUP BY Team ORDER BY batters DESC;
-- Q4 Bowling totals per season
SELECT '2025' AS season, SUM(Wkts) wickets, ROUND(AVG(ER),2) avg_economy FROM (SELECT * FROM bowlers_2025 ORDER BY Wkts DESC LIMIT 10) t
UNION ALL
SELECT '2026', SUM(Wkts), ROUND(AVG(ER),2) FROM (SELECT * FROM bowlers_2026 ORDER BY Wkts DESC LIMIT 10) t;
-- Q5 Top-10 bowlers with economy under 8
SELECT Player, Wkts, ER FROM (SELECT * FROM bowlers_2026 ORDER BY Wkts DESC LIMIT 10) t WHERE ER < 8;

-- ===== Match-level queries (table: matches, from IPL_Matches_Data_2008_2026.csv; season is VARCHAR) =====
-- Q6 Toss: how often did toss winners win?
SELECT season, COUNT(*) AS decided,
       SUM(toss_winner = winner) AS toss_winner_wins,
       ROUND(100*SUM(toss_winner = winner)/COUNT(*),1) AS pct
FROM matches WHERE season IN ('2025','2026') AND result_type = 'complete'
GROUP BY season;
-- Q7 Chasing vs defending, and average first-innings score
WITH m AS (
  SELECT season, winner, venue,
    CASE WHEN toss_decision = 'bat' THEN toss_winner
         WHEN toss_winner = team1 THEN team2 ELSE team1 END AS bat_first,
    team1, team1_runs, team2_runs
  FROM matches WHERE season IN ('2025','2026') AND result_type = 'complete')
SELECT season, COUNT(*) AS decided,
       SUM(winner <> bat_first) AS chase_wins,
       ROUND(100*SUM(winner <> bat_first)/COUNT(*),1) AS chase_pct,
       ROUND(AVG(CASE WHEN bat_first = team1 THEN team1_runs ELSE team2_runs END),1) AS avg_first_innings
FROM m GROUP BY season;
-- Q8 Venue: average first-innings score by venue (4+ matches)
WITH m AS (
  SELECT season, venue,
    CASE WHEN toss_decision = 'bat' THEN toss_winner
         WHEN toss_winner = team1 THEN team2 ELSE team1 END AS bat_first,
    team1, team1_runs, team2_runs
  FROM matches WHERE season IN ('2025','2026') AND result_type = 'complete')
SELECT season, venue, COUNT(*) AS matches,
       ROUND(AVG(CASE WHEN bat_first = team1 THEN team1_runs ELSE team2_runs END),1) AS avg_first_innings
FROM m GROUP BY season, venue HAVING COUNT(*) >= 4 ORDER BY season, avg_first_innings DESC;
