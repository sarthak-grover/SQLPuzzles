+--------------+---------+
| Column Name | Type |
+--------------+---------+
| player_id | int |
| device_id | int |
| event_date | date |
| games_played | int |
+--------------+---------+
(player_id, event_date) is the primary key of this table.
This table shows the activity of players of some game.
Solution
01/21/2020 (MySQL):
Each row is a record of a player who logged in and played a number of games
(possibly 0) before logging out on some day using some device.
Write an SQL query that reports for each player and date, how many games played
so far by the player. That is, the total number of games played by the player
until that date. Check the example for clarity.
The query result format is in the following example:
Activity table:
+-----------+-----------+------------+--------------+
| player_id | device_id | event_date | games_played |
+-----------+-----------+------------+--------------+
| 1 | 2 | 2016-03-01 | 5 |
| 1 | 2 | 2016-05-02 | 6 |
| 1 | 3 | 2017-06-25 | 1 |
| 3 | 1 | 2016-03-02 | 0 |
| 3 | 4 | 2018-07-03 | 5 |
+-----------+-----------+------------+--------------+





DROP TABLE IF EXISTS temp_534_Activity

CREATE TABLE temp_534_Activity (
    player_id INT,
    device_id INT,
    event_date DATE,
    games_played INT,
    CONSTRAINT PK_Activity PRIMARY KEY (player_id, event_date)
);


INSERT INTO temp_534_Activity (player_id, device_id, event_date, games_played)
VALUES 
(1, 2, '2016-03-01', 5),
(1, 2, '2016-05-02', 6),
(1, 3, '2017-06-25', 1),
(3, 1, '2016-03-02', 0),
(3, 4, '2018-07-03', 5);


SELECT * , SUM(games_played) OVER (PARTITION BY player_id ORDER BY EVENT_DATE) AS [gams_played_so_far]
FROM temp_534_Activity
