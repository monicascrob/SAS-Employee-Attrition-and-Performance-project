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

title1 'All employee variables are analyzed for relationship(s) with attrition';
title2 'This multivariate analysis between employee variables and attrition (dependent variable is the variable to model)';
title3 'What company survey drivers impact attrition for each employee?';
     proc reg       data=work.ibm_hr_analytics_new;
          model     Attrition_Indicator =
          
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
                    Age 
                    / selection=stepwise slentry=0.05 slstay=0.05;
                    output out=ibm_hr_analytics_new p=Attrition_Prediction;
     run;
     quit;
     
     data IBM_HR_Analytics_New; 
     	set IBM_HR_Analytics_New;
     	
     	if Attrition_Prediction>0.25 then 	Modeled_Attrition='Yes';
     	else								Modeled_Attrition='No';
     	
     run;
     
title1 ' ';
title2 ' ';
title3 'How accurate is the model with actual attrition results?';
     proc freq data=IBM_HR_Analytics_New;
     	table Attrition * Modeled_Attrition;
     run;

