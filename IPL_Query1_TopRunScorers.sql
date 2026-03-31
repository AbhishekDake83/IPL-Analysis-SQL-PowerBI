SELECT Top 10
    p.Player_Name,
    SUM(CAST(b.Batsman_Scored AS INT)) AS Total_Runs
FROM Ball_by_Ball b
JOIN Player p ON b.Striker_Id = p.Player_Id
WHERE ISNUMERIC(b.Batsman_Scored) = 1
GROUP BY p.Player_Name
ORDER BY Total_Runs DESC
