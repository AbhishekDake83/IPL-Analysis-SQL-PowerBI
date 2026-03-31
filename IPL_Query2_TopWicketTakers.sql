--top 10 wicket takers

SELECT TOP 10
 p.Player_Name,
 COUNT(b.Dissimal_Type) AS Total_Wickets
 FROM Ball_by_Ball b
 JOIN Player P on b.Bowler_Id=p.Player_Id
 WHERE b.Dissimal_Type IS NOT NULL 
 GROUP BY p.Player_Name
 ORDER BY Total_Wickets DESC
 
