--Which player won the Orange Cap each season?

Select p.Player_Name, s.Season_Year
From Player p
Join Season s ON s.Orange_Cap_Id=p.Player_Id
Order by Season_Year 