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

title1 'Employee common factors';
title2 'Factor analysis to create common themes among employess to create an actionable program';
title3 'What are the common themes across the employee base that could be used to form a program for 
employees that would resonate with them?';

     proc factor data=IBM_HR_Analytics_New
                    (drop=    distance HourlyRate EmployeeNumber 
                              EmployeeCount DailyRate MonthlyRate StandardHours) 
                              
          n=4 score out=IBM_HR_Analytics_New;
     run;

     data IBM_HR_Analytics_New; 
     	set IBM_HR_Analytics_New;
     	          
               if Factor1>max(Factor2,Factor3,Factor4) then Factor='Factor 1';
          else if Factor2>max(Factor1,Factor3,Factor4) then Factor='Factor 2';
          else if Factor3>max(Factor2,Factor1,Factor4) then Factor='Factor 3';
          else if Factor4>max(Factor2,Factor3,Factor1) then Factor='Factor 4';
     run;
     
title3 'Select the top 4 Factor / themes by Employee Cluster to help develop an HR retention program, 
that likely influences whether an employee stays or leaves';
     proc tabulate data=IBM_HR_Analytics_New;
     	class 	Employee_Cluster 
     			Factor;
     	var   	Attrition_Indicator;
     	tables	Employee_Cluster, Factor*(Attrition_Indicator)*mean*f=8.4; 
     run;

