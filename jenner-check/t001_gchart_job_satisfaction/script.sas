options nocenter;

title1 'Average Employee job satisfaction by Department';
title2 'Overall job statisfaction 1-low and 4-high';
     proc gchart    data=work.ibm_hr_analytics;
          vbar3d    Department / sumvar=JobSatisfaction type=mean outside=mean;
          format    JobSatisfaction comma12.2;
          label     JobSatisfaction='Job Satisfaction';
          run;

title1 'Average Employee job satisfaction by education';
title2 'By education feield specialty and job statisfaction 1-low and 4-high';
     proc gchart    data=IBM_HR_Analytics;
          vbar3d    EducationField / type=mean sumvar=JobSatisfaction discrete outside=mean;
          format    JobSatisfaction 4.2;
          label     JobSatisfaction='Job Satisfaction';
          run;
          quit;
  

