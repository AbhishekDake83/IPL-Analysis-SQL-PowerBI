--Which team won the most matches overall across all seasons.

Select t.Team_Name, Count(m.Match_Winner_Id) AS No_Of_Wins
From Match m
Join Team t ON t.Team_Id = m.Match_Winner_Id
Group By t.Team_Name
Order By No_Of_Wins desc