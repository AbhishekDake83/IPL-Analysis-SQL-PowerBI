--How many matches did each team win while batting first vs chasing?

Select t.Team_Name, Count(*) as No_of_Wins, 
   CASE 
   When m.Toss_Winner_ID = m.Match_Winner_Id AND m.Toss_Decision ='bat' Then 'Batting First'
   When m.Toss_Winner_ID = m.Match_Winner_Id AND m.Toss_Decision ='field' Then 'Chasing'
   When m.Toss_Winner_ID != m.Match_Winner_Id AND m.Toss_Decision ='bat' Then 'Chasing'
   When m.Toss_Winner_ID != m.Match_Winner_Id AND m.Toss_Decision ='field' Then 'Batting First'
   End as Win_Type
From Team t
Join Match m On m.Match_Winner_Id=t.Team_Id
Group by CASE 
   When m.Toss_Winner_ID = m.Match_Winner_Id AND m.Toss_Decision ='bat' Then 'Batting First'
   When m.Toss_Winner_ID = m.Match_Winner_Id AND m.Toss_Decision ='field' Then 'Chasing'
   When m.Toss_Winner_ID != m.Match_Winner_Id AND m.Toss_Decision ='bat' Then 'Chasing'
   When m.Toss_Winner_ID != m.Match_Winner_Id AND m.Toss_Decision ='field' Then 'Batting First'
   End, t.Team_Name


