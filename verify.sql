-- Read-only sanity checks for the World Cup database.
SELECT COUNT(*) AS team_count FROM teams;
SELECT COUNT(*) AS game_count FROM games;

-- These queries should return zero rows if all game references are valid.
SELECT g.game_id, g.winner_id, g.opponent_id
FROM games AS g
LEFT JOIN teams AS winner ON winner.team_id = g.winner_id
LEFT JOIN teams AS opponent ON opponent.team_id = g.opponent_id
WHERE winner.team_id IS NULL OR opponent.team_id IS NULL;

-- Games grouped by tournament year and round.
SELECT year, round, COUNT(*) AS games
FROM games
GROUP BY year, round
ORDER BY year, round;
