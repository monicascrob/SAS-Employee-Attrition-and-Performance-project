options nocenter;

     data IBM_HR_Analytics_New; 
     	set IBM_HR_Analytics;
     
          if Attrition='Yes'                      then Attrition_Indicator=1;   else Attrition_Indicator=0;
          if MaritalStatus='Married'              then Married_Indicator=1;     else Married_Indicator=0;
          if BusinessTravel='Non-Travel'          then Non_Travel_Indicator=1;  else Non_Travel_Indicator=0; 
          if Department='Research & Development'  then Research_Development=1;  else Research_Development=0;  
          if Department='Sales'                   then Sales=1;                 else Sales=0;  
          if Department='Human Resources'         then Human_Resources=1;       else Human_Resources=0;  
          if Gender='Male'                        then Male_Indicator=1;        else Male_Indicator=0;
          if OverTime='Yes'                       then OverTime_Indicator=1;    else OverTime_Indicator=0;
          AnnualIncome=MonthlyIncome*12;
     run;

title1 'Employee clusters (grouping of employees) based on attrition';
title2 'This cluster analysis is used to cluster employess into actionable groups for HR programs';
title3 'Are there like-employee groups that are at a higher risk for 
attrition and could be addressed holistically versus individually?';

     proc fastclus  data=IBM_HR_Analytics_New maxclusters=4 
     
                    out =IBM_HR_Analytics_New cluster=Employee_Cluster;
                    
          var       Attrition_Indicator
                    JobSatisfaction
                    RelationshipSatisfaction
                    EnvironmentSatisfaction
                    Research_Development 
                    Sales 
                    Non_Travel_Indicator 
                    Human_Resources
                    Married_Indicator 
                    AnnualIncome
                    DistanceFromHome
                    Education
                    Male_Indicator
                    NumCompaniesWorked
                    PercentSalaryHike
                    OverTime_Indicator
                    PerformanceRating
                    StockOptionLevel
                    TotalWorkingYears
                    TrainingTimesLastYear
                    WorkLifeBalance
                    YearsAtCompany
                    YearsInCurrentRole
                    YearsSinceLastPromotion
                    YearsWithCurrManager
                    ;
     run;
     quit;

title1 'Employee clusters different characteristics';
title2 'Cluster analysis to cluster employess into actionable clusters';
     proc tabulate  data=IBM_HR_Analytics_New;
     
          class     Employee_Cluster;
          
         
          var       Attrition_Indicator 
                    JobSatisfaction 
                    Married_Indicator
                    AnnualIncome
                    Age
                    YearsSinceLastPromotion
                    DistanceFromHome    
                    YearsWithCurrManager     
                    NumCompaniesWorked
                    WorkLifeBalance
                    YearsInCurrentRole
                    OverTime_Indicator
                    Research_Development
                    StockOptionLevel
                    Non_Travel_Indicator
                    ;
                    
          tables    Attrition_Indicator      *mean='% Attrition'                *f=percent12.2 
                    JobSatisfaction          *mean='Job Satisfaction'           *f=comma12.2 
                    Married_Indicator        *mean='% Married'                  *f=percent12.2 
                    AnnualIncome             *mean='Annual Income'              *f=dollar12. 
                    Age                      *mean='Age'                        *f=comma12.
                    YearsSinceLastPromotion  *mean='Years Since Last Promotion' *f=comma12.2 
                    DistanceFromHome         *mean='Distance From Home'         *f=comma12.2 
                    YearsWithCurrManager     *mean='Years With Current Manager' *f=comma12.2 
                    NumCompaniesWorked       *mean='Number Companies Worked'    *f=comma12.2 
                    WorkLifeBalance          *mean='Work Life Balance'          *f=comma12.2 
                    YearsInCurrentRole       *mean='Years In Current Role'      *f=comma12.2 
                    OverTime_Indicator       *mean='% Worked Over Time'         *f=percent12.2 
                    StockOptionLevel		 *mean='Stock Option Level'         *f=percent12.2 
                    Non_Travel_Indicator	 *mean='% Not Traveling'            *f=percent12.2 
                    n='Number of Employees'
                    
                    ,Employee_Cluster='Employee Cluster' all='Overall';
     run;

