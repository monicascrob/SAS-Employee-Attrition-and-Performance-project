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

title1 'Employee job satisfaction correlation with attrition';
title2 'Correlation analysis between attrition and job satisfaction';
     proc corr      data=IBM_HR_Analytics_New;
          with      JobSatisfaction
                    RelationshipSatisfaction
                    EnvironmentSatisfaction
                    ;                   
          var       Attrition_Indicator;
     run;
     
title1 'All employee survey respinses and their relationship(s) with attrition';
title2 'Correlation analysis between all employee survey responses and attrition';
     proc corr      data=IBM_HR_Analytics_New nosimple;
         var        Attrition_Indicator;
         with       JobSatisfaction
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
                    Age;
     run;

