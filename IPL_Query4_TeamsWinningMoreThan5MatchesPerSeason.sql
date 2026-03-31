--Which teams won more than 5 matches in a single season?

Select S.Season_Year,Count(M.Match_Winner_Id) as No_of_Wins,
M.Season_Id,T.Team_Name 
From Match M
Join Team T ON T.Team_Id = M.Match_Winner_Id
Join Season S ON S.Season_Id = M.Season_Id
Group by T.Team_Name, S.Season_Year,M.Season_Id
Having Count(M.Match_Winner_Id)>5 
Order by S.Season_Year
