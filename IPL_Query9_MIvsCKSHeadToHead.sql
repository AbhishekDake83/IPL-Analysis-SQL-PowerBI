--Head to head Mi vs CSK

Select t3.Team_Name AS Winner, Count(t3.Team_Name) as No_of_Wins
From Match m
Join Team t1 ON t1.Team_Id = m.Team_Name_Id
Join Team t2 ON t2.Team_Id = m.Opponent_Team_Id
Join Team t3 ON t3.Team_Id = m.Match_Winner_Id
Where (t1.Team_Name='Mumbai Indians' AND t2.Team_Name='Chennai Super Kings') OR 
(t1.Team_Name='Chennai Super Kings' AND t2.Team_Name='Mumbai Indians')
Group by t3.Team_Name
Order by No_of_Wins desc