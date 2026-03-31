--Most Man of the Match awards

Select p.Player_Name,
       Count(m.Man_Of_The_Match_Id) as No_of_Motm
From Match m
Join Player p ON p.Player_Id=m.Man_Of_The_Match_Id
Group by p.Player_Name
Order by No_of_Motm Desc