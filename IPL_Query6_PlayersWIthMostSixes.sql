--Players with most sixes?

Select Top 10 p.Player_Name,
       Count(b.Batsman_Scored) as No_of_Sixes
From Ball_by_Ball b
Join Player p ON p.Player_Id=b.Striker_Id
Where b.Batsman_Scored = '6'
Group by p.Player_Name
Order by No_of_Sixes Desc