/* cap input rows for the captured run */
options obs=100;

/* stand-in for the xlsx import in the original script: 90 made-up employee rows with the same columns as the IBM dataset */
data IBM_HR_Analytics;
  infile datalines dsd dlm='|' truncover;
  length Age 8 Attrition $40 BusinessTravel $40 DailyRate 8 Department $40 DistanceFromHome 8 Education 8 EducationField $40 EmployeeCount 8 EmployeeNumber 8 EnvironmentSatisfaction 8 Gender $40 HourlyRate 8 JobInvolvement 8 JobLevel 8 JobRole $40 JobSatisfaction 8 MaritalStatus $40 MonthlyIncome 8 MonthlyRate 8 NumCompaniesWorked 8 Over18 $40 OverTime $40 PercentSalaryHike 8 PerformanceRating 8 RelationshipSatisfaction 8 StandardHours 8 StockOptionLevel 8 TotalWorkingYears 8 TrainingTimesLastYear 8 WorkLifeBalance 8 YearsAtCompany 8 YearsInCurrentRole 8 YearsSinceLastPromotion 8 YearsWithCurrManager 8;
  input Age Attrition BusinessTravel DailyRate Department DistanceFromHome Education EducationField EmployeeCount EmployeeNumber EnvironmentSatisfaction Gender HourlyRate JobInvolvement JobLevel JobRole JobSatisfaction MaritalStatus MonthlyIncome MonthlyRate NumCompaniesWorked Over18 OverTime PercentSalaryHike PerformanceRating RelationshipSatisfaction StandardHours StockOptionLevel TotalWorkingYears TrainingTimesLastYear WorkLifeBalance YearsAtCompany YearsInCurrentRole YearsSinceLastPromotion YearsWithCurrManager;
  datalines;
29|No|Travel_Rarely|476|Research & Development|14|4|Life Sciences|1|1|2|Male|100|4|1|Research Scientist|3|Divorced|2879|7056|3|Y|No|21|3|4|80|0|0|1|1|0|0|0|0
28|No|Travel_Rarely|1421|Human Resources|23|1|Other|1|2|1|Male|93|4|3|Human Resources|1|Married|4575|22187|7|Y|No|16|3|2|80|1|3|5|2|3|0|3|1
56|Yes|Travel_Rarely|1301|Sales|14|1|Life Sciences|1|3|3|Female|74|4|4|Sales Executive|1|Single|13901|6066|4|Y|Yes|18|3|1|80|2|30|5|4|15|10|7|9
44|Yes|Travel_Rarely|807|Research & Development|13|4|Technical Degree|1|4|1|Male|87|4|3|Research Scientist|1|Single|10527|17107|8|Y|No|15|4|3|80|3|21|1|2|14|5|2|9
31|Yes|Travel_Frequently|952|Sales|5|5|Other|1|5|1|Female|80|4|4|Sales Executive|3|Married|7689|6392|7|Y|Yes|21|4|1|80|1|10|0|2|7|0|7|2
30|No|Travel_Rarely|444|Research & Development|28|2|Other|1|6|4|Male|62|3|3|Research Scientist|2|Married|7663|7025|1|Y|No|24|4|4|80|3|9|3|3|9|0|1|0
29|Yes|Travel_Frequently|600|Sales|23|5|Life Sciences|1|7|3|Male|63|3|2|Sales Executive|2|Married|5913|10300|8|Y|No|19|3|2|80|1|5|6|2|5|5|4|3
34|No|Travel_Frequently|1215|Research & Development|26|3|Marketing|1|8|1|Male|43|2|4|Research Scientist|3|Single|7628|14066|3|Y|No|18|3|4|80|2|9|6|1|9|5|0|0
27|No|Travel_Frequently|1248|Human Resources|13|1|Medical|1|9|2|Male|33|2|4|Human Resources|3|Divorced|4956|7789|7|Y|Yes|21|3|2|80|1|0|0|1|0|0|0|0
26|Yes|Non-Travel|967|Human Resources|9|5|Technical Degree|1|10|2|Male|75|4|4|Human Resources|1|Divorced|2985|7284|8|Y|Yes|13|3|4|80|1|0|4|1|0|0|0|0
31|No|Travel_Rarely|1447|Sales|2|2|Medical|1|11|3|Male|42|4|1|Sales Executive|3|Single|6776|17524|5|Y|No|20|3|3|80|3|8|4|4|8|1|8|0
35|No|Non-Travel|792|Human Resources|14|1|Medical|1|12|3|Male|49|3|2|Human Resources|4|Married|4747|7497|7|Y|Yes|14|3|4|80|3|7|1|2|7|3|7|2
47|No|Non-Travel|1239|Sales|15|1|Technical Degree|1|13|3|Female|95|1|1|Sales Executive|3|Single|9684|6433|1|Y|Yes|15|3|1|80|1|18|2|2|10|6|3|5
36|Yes|Travel_Rarely|1171|Research & Development|29|1|Marketing|1|14|1|Male|63|1|2|Research Scientist|3|Single|8668|11665|1|Y|Yes|18|3|3|80|3|11|2|2|11|8|7|11
53|No|Travel_Rarely|893|Sales|15|5|Medical|1|15|3|Female|32|3|1|Sales Executive|2|Single|15375|3604|8|Y|No|19|3|4|80|1|32|3|1|5|2|0|1
47|No|Non-Travel|586|Human Resources|13|3|Life Sciences|1|16|2|Male|39|3|4|Human Resources|2|Single|11194|4815|1|Y|No|21|4|3|80|1|18|5|3|12|8|4|11
49|No|Travel_Frequently|800|Sales|2|3|Medical|1|17|3|Male|30|3|4|Sales Executive|3|Single|14040|18553|4|Y|No|19|3|2|80|0|28|0|3|8|7|0|4
29|Yes|Travel_Rarely|1097|Sales|25|3|Technical Degree|1|18|2|Female|48|1|4|Sales Executive|3|Divorced|4517|25972|8|Y|No|13|3|2|80|0|1|0|1|1|1|0|1
43|No|Travel_Frequently|306|Sales|15|1|Other|1|19|1|Male|90|3|1|Sales Executive|1|Married|11354|10693|3|Y|No|14|4|4|80|3|21|0|4|14|8|0|10
38|No|Non-Travel|573|Human Resources|1|4|Life Sciences|1|20|4|Female|42|2|4|Human Resources|3|Married|8846|19925|4|Y|Yes|18|4|4|80|0|16|4|2|16|6|1|4
25|No|Travel_Rarely|484|Research & Development|5|5|Marketing|1|21|3|Male|95|3|1|Research Scientist|3|Divorced|2863|14966|3|Y|No|18|4|4|80|0|0|1|1|0|0|0|0
48|Yes|Travel_Frequently|1115|Research & Development|4|2|Life Sciences|1|22|3|Female|77|1|4|Research Scientist|3|Married|11029|22306|1|Y|Yes|16|4|3|80|0|22|2|1|4|3|4|3
38|No|Travel_Rarely|1119|Sales|29|5|Other|1|23|2|Male|36|4|4|Sales Executive|2|Divorced|9702|7540|4|Y|No|18|3|2|80|1|17|3|4|8|6|8|5
38|No|Travel_Rarely|642|Research & Development|21|2|Life Sciences|1|24|2|Female|100|2|4|Research Scientist|2|Married|8515|17744|6|Y|No|13|3|2|80|0|14|1|3|14|4|6|10
25|No|Travel_Frequently|853|Human Resources|11|1|Technical Degree|1|25|3|Female|46|2|1|Human Resources|4|Married|3210|11141|6|Y|No|17|4|4|80|2|1|6|1|1|1|1|0
22|No|Travel_Frequently|1219|Sales|8|1|Medical|1|26|2|Male|96|1|4|Sales Executive|4|Single|4162|21071|0|Y|No|11|3|2|80|0|0|5|3|0|0|0|0
36|No|Travel_Frequently|834|Sales|8|5|Life Sciences|1|27|1|Female|88|3|3|Sales Executive|1|Divorced|4535|10941|7|Y|No|19|3|2|80|0|5|3|3|5|5|1|0
21|No|Travel_Frequently|369|Sales|23|3|Technical Degree|1|28|3|Female|55|1|3|Sales Executive|2|Divorced|2928|19543|1|Y|No|14|4|2|80|2|0|6|2|0|0|0|0
49|No|Travel_Rarely|599|Sales|13|1|Medical|1|29|1|Male|83|1|1|Sales Executive|2|Single|13825|15888|7|Y|No|25|3|1|80|0|26|1|3|9|1|7|9
31|No|Travel_Rarely|460|Sales|9|1|Marketing|1|30|4|Male|56|4|3|Sales Executive|3|Married|2446|17170|1|Y|No|11|4|2|80|2|0|4|4|0|0|0|0
40|Yes|Travel_Rarely|826|Sales|7|1|Other|1|31|3|Female|64|3|1|Sales Executive|4|Married|6456|25596|5|Y|Yes|25|3|3|80|0|12|5|1|12|0|6|3
34|No|Travel_Frequently|674|Sales|1|3|Medical|1|32|2|Female|70|4|3|Sales Executive|3|Divorced|6743|5589|8|Y|No|14|4|2|80|1|12|3|1|12|12|6|12
22|Yes|Travel_Rarely|497|Human Resources|14|4|Technical Degree|1|33|2|Male|47|4|4|Human Resources|1|Divorced|2344|25089|3|Y|No|22|3|3|80|2|0|2|3|0|0|0|0
36|No|Travel_Rarely|968|Research & Development|3|4|Marketing|1|34|2|Male|42|4|1|Research Scientist|2|Single|8918|3147|7|Y|Yes|25|3|4|80|2|13|0|3|13|3|2|3
27|Yes|Travel_Rarely|516|Sales|21|5|Other|1|35|3|Male|34|3|3|Sales Executive|2|Single|7522|4447|3|Y|No|15|3|2|80|0|8|6|3|8|3|1|5
43|Yes|Travel_Frequently|1426|Research & Development|5|5|Life Sciences|1|36|2|Female|64|4|3|Research Scientist|4|Divorced|9065|13079|6|Y|No|11|3|3|80|3|19|3|1|9|1|3|0
32|No|Non-Travel|1046|Research & Development|15|2|Medical|1|37|1|Male|100|2|4|Research Scientist|2|Single|4713|21771|5|Y|No|22|3|2|80|2|3|2|2|3|1|0|3
30|Yes|Travel_Frequently|409|Human Resources|20|4|Life Sciences|1|38|2|Male|81|2|4|Human Resources|2|Single|7827|21527|3|Y|No|11|4|2|80|3|11|2|1|11|7|3|4
35|No|Non-Travel|927|Sales|21|4|Marketing|1|39|2|Female|79|3|4|Sales Executive|3|Divorced|9153|17363|2|Y|Yes|11|3|4|80|3|14|1|4|14|13|0|10
49|Yes|Non-Travel|1344|Human Resources|22|1|Life Sciences|1|40|2|Male|70|1|1|Human Resources|3|Divorced|12910|15381|2|Y|No|11|3|1|80|1|26|1|4|12|1|1|2
30|No|Travel_Rarely|820|Research & Development|17|4|Medical|1|41|3|Male|70|3|1|Research Scientist|3|Single|7019|8966|6|Y|No|13|3|3|80|3|9|1|3|9|9|4|2
53|No|Non-Travel|1060|Sales|9|4|Marketing|1|42|2|Female|72|1|4|Sales Executive|1|Single|14114|8791|0|Y|Yes|15|3|3|80|2|30|5|1|11|7|8|8
22|Yes|Travel_Rarely|345|Human Resources|2|1|Other|1|43|3|Female|43|3|2|Human Resources|1|Married|4675|22123|4|Y|Yes|20|3|2|80|2|0|4|4|0|0|0|0
28|No|Travel_Frequently|323|Sales|2|5|Marketing|1|44|4|Female|61|2|1|Sales Executive|2|Single|6796|5016|8|Y|No|11|4|2|80|1|9|1|1|4|3|1|0
20|Yes|Travel_Rarely|914|Sales|21|1|Technical Degree|1|45|1|Female|85|4|1|Sales Executive|4|Divorced|3267|24480|7|Y|No|13|3|1|80|2|0|1|1|0|0|0|0
41|No|Travel_Rarely|1339|Sales|1|2|Marketing|1|46|2|Male|50|3|2|Sales Executive|3|Married|7788|13766|3|Y|Yes|17|4|4|80|0|14|6|1|1|1|1|1
34|Yes|Non-Travel|631|Research & Development|12|2|Life Sciences|1|47|1|Male|47|1|1|Research Scientist|2|Divorced|6286|4529|1|Y|Yes|24|3|2|80|0|11|6|4|11|9|1|9
35|No|Travel_Rarely|903|Sales|11|3|Technical Degree|1|48|3|Male|74|3|3|Sales Executive|3|Single|9197|15059|5|Y|No|23|4|3|80|0|13|6|4|3|0|0|0
47|No|Travel_Frequently|648|Sales|14|1|Other|1|49|2|Female|36|1|3|Sales Executive|2|Married|11703|6135|7|Y|No|22|3|4|80|2|21|6|3|11|7|0|8
30|No|Travel_Rarely|968|Human Resources|12|1|Technical Degree|1|50|4|Male|84|1|3|Human Resources|1|Single|6748|12933|4|Y|No|17|3|4|80|1|7|3|2|7|7|2|1
58|No|Travel_Frequently|1198|Human Resources|23|3|Other|1|51|2|Male|72|4|2|Human Resources|4|Divorced|15994|9277|4|Y|No|15|3|2|80|1|38|5|3|18|10|8|4
53|No|Travel_Frequently|609|Human Resources|5|3|Marketing|1|52|4|Female|55|1|1|Human Resources|1|Married|12950|9764|6|Y|Yes|18|3|1|80|3|29|6|4|7|5|3|4
34|No|Travel_Frequently|1162|Human Resources|28|2|Other|1|53|2|Male|45|4|4|Human Resources|3|Married|4042|11513|1|Y|No|25|4|2|80|3|3|5|2|3|3|0|1
47|No|Travel_Rarely|378|Research & Development|9|5|Medical|1|54|2|Male|96|3|1|Research Scientist|3|Divorced|10656|17967|8|Y|No|14|4|1|80|2|19|4|3|0|0|0|0
49|No|Travel_Frequently|425|Research & Development|1|1|Technical Degree|1|55|4|Female|63|1|2|Research Scientist|3|Married|11614|16122|8|Y|No|14|4|4|80|1|23|1|2|5|3|5|0
32|No|Travel_Frequently|902|Sales|25|5|Medical|1|56|4|Female|59|3|4|Sales Executive|3|Divorced|4392|11308|6|Y|No|21|3|4|80|0|2|6|3|2|2|2|0
35|No|Travel_Frequently|416|Research & Development|3|5|Marketing|1|57|2|Female|31|1|2|Research Scientist|1|Single|7091|24494|4|Y|No|15|3|2|80|1|11|1|4|11|7|6|9
29|No|Travel_Rarely|1198|Research & Development|22|1|Other|1|58|1|Female|83|2|2|Research Scientist|3|Married|5924|19157|8|Y|Yes|11|4|4|80|1|5|5|4|5|1|1|5
51|No|Travel_Frequently|1067|Sales|14|4|Life Sciences|1|59|2|Female|33|1|1|Sales Executive|4|Divorced|12665|13828|1|Y|No|19|4|4|80|1|27|0|2|19|0|2|10
46|Yes|Non-Travel|407|Human Resources|27|3|Marketing|1|60|3|Female|81|3|3|Human Resources|2|Divorced|11430|14298|3|Y|Yes|21|4|1|80|2|24|1|3|3|2|3|3
39|Yes|Travel_Rarely|312|Human Resources|2|2|Technical Degree|1|61|1|Female|48|1|2|Human Resources|4|Single|8480|24856|7|Y|No|21|3|1|80|1|15|6|1|15|2|0|12
26|Yes|Travel_Frequently|411|Research & Development|16|5|Other|1|62|1|Male|83|4|4|Research Scientist|3|Single|4183|3463|6|Y|Yes|20|3|4|80|3|6|4|1|4|2|4|2
50|Yes|Travel_Rarely|548|Sales|5|4|Life Sciences|1|63|3|Male|87|2|1|Sales Executive|1|Married|12161|25768|2|Y|No|22|3|3|80|3|28|3|3|20|0|6|0
22|Yes|Non-Travel|422|Sales|11|3|Other|1|64|4|Female|51|2|1|Sales Executive|3|Married|5392|24131|2|Y|No|21|4|4|80|3|4|6|4|0|0|0|0
56|No|Travel_Rarely|1071|Research & Development|13|4|Other|1|65|2|Female|66|1|3|Research Scientist|2|Married|14605|11782|6|Y|No|13|3|3|80|1|31|6|2|8|0|5|0
55|No|Travel_Rarely|933|Research & Development|20|1|Technical Degree|1|66|4|Male|62|1|4|Research Scientist|4|Married|14758|20713|1|Y|No|19|3|1|80|1|28|3|3|17|2|8|17
40|No|Travel_Frequently|1035|Human Resources|13|5|Medical|1|67|2|Male|93|3|1|Human Resources|2|Married|7037|23733|7|Y|Yes|23|3|2|80|2|11|4|1|11|3|3|3
37|No|Travel_Frequently|498|Research & Development|15|5|Other|1|68|2|Female|34|3|2|Research Scientist|4|Single|5596|15392|1|Y|No|11|3|1|80|2|7|6|4|0|0|0|0
24|No|Travel_Rarely|1218|Research & Development|28|2|Marketing|1|69|2|Male|52|1|3|Research Scientist|1|Married|3610|4942|8|Y|No|25|3|1|80|2|0|6|4|0|0|0|0
26|No|Travel_Rarely|1067|Sales|16|4|Medical|1|70|4|Male|48|1|4|Sales Executive|1|Divorced|4997|9393|0|Y|No|13|3|1|80|2|4|5|2|0|0|0|0
26|No|Travel_Frequently|592|Research & Development|11|2|Life Sciences|1|71|2|Female|100|2|4|Research Scientist|3|Single|5273|11729|6|Y|No|17|3|2|80|0|2|2|3|2|0|2|1
30|No|Non-Travel|732|Research & Development|18|4|Marketing|1|72|1|Female|55|3|4|Research Scientist|1|Married|6334|10820|3|Y|Yes|12|4|3|80|3|5|1|1|3|2|3|3
38|No|Travel_Frequently|680|Human Resources|12|4|Life Sciences|1|73|4|Male|65|2|2|Human Resources|2|Single|8706|20093|3|Y|No|22|3|2|80|0|13|6|1|0|0|0|0
51|Yes|Travel_Frequently|413|Human Resources|17|3|Marketing|1|74|3|Female|41|1|4|Human Resources|3|Married|13928|7367|4|Y|Yes|14|3|3|80|0|28|1|3|6|1|3|4
58|Yes|Non-Travel|1081|Human Resources|19|1|Marketing|1|75|1|Female|87|1|2|Human Resources|1|Single|16614|10980|1|Y|No|14|3|2|80|0|38|2|3|16|14|8|2
21|Yes|Non-Travel|666|Human Resources|2|3|Life Sciences|1|76|4|Female|94|3|1|Human Resources|2|Single|3434|6982|6|Y|No|25|3|2|80|1|3|1|4|3|2|0|3
45|No|Travel_Frequently|1120|Human Resources|8|3|Technical Degree|1|77|3|Female|36|3|2|Human Resources|1|Divorced|12237|14580|3|Y|No|24|4|1|80|2|25|0|2|20|12|6|19
40|No|Non-Travel|395|Sales|26|1|Life Sciences|1|78|3|Female|99|1|1|Sales Executive|4|Married|9108|6987|8|Y|No|11|4|2|80|0|15|2|1|15|0|3|4
42|No|Travel_Frequently|890|Research & Development|9|2|Life Sciences|1|79|3|Female|58|4|2|Research Scientist|2|Divorced|10902|15019|7|Y|No|25|3|4|80|3|22|6|3|1|1|1|1
35|No|Travel_Frequently|1440|Sales|11|4|Marketing|1|80|3|Male|67|1|1|Sales Executive|4|Single|6827|21059|1|Y|Yes|20|3|4|80|0|11|4|4|6|4|6|3
42|Yes|Travel_Frequently|1360|Research & Development|4|4|Marketing|1|81|2|Female|43|1|4|Research Scientist|3|Divorced|11151|22196|1|Y|Yes|18|4|2|80|3|19|6|3|7|2|6|5
58|No|Non-Travel|1087|Human Resources|21|3|Life Sciences|1|82|4|Female|86|3|2|Human Resources|3|Divorced|16874|12962|2|Y|Yes|17|4|2|80|0|36|6|3|14|11|7|4
58|No|Non-Travel|939|Research & Development|18|5|Technical Degree|1|83|4|Female|89|3|1|Research Scientist|1|Divorced|15478|25158|5|Y|Yes|18|3|1|80|1|35|0|4|6|3|0|0
52|No|Travel_Frequently|1385|Research & Development|24|1|Medical|1|84|3|Female|76|1|3|Research Scientist|4|Divorced|12456|8753|1|Y|No|21|3|3|80|3|23|5|2|17|4|3|13
38|No|Non-Travel|386|Human Resources|23|4|Life Sciences|1|85|1|Female|100|1|3|Human Resources|1|Married|7296|6227|0|Y|No|21|3|2|80|1|11|3|3|11|3|6|2
54|No|Travel_Rarely|505|Human Resources|3|2|Other|1|86|4|Female|85|1|1|Human Resources|2|Divorced|11886|21967|5|Y|Yes|13|3|3|80|2|27|1|1|18|6|6|3
26|Yes|Travel_Frequently|411|Research & Development|20|2|Medical|1|87|2|Male|50|2|3|Research Scientist|1|Single|3929|17923|4|Y|Yes|17|3|4|80|0|5|1|4|5|3|5|0
57|Yes|Travel_Rarely|315|Human Resources|29|3|Technical Degree|1|88|3|Male|72|4|3|Human Resources|2|Married|15102|24341|1|Y|Yes|12|4|3|80|1|33|3|2|9|6|7|0
38|Yes|Travel_Rarely|489|Research & Development|7|3|Other|1|89|2|Female|89|2|2|Research Scientist|1|Married|9791|14564|3|Y|No|22|4|4|80|1|14|2|4|13|0|4|10
33|No|Travel_Rarely|557|Human Resources|28|1|Other|1|90|1|Female|79|1|2|Human Resources|3|Married|7239|3491|6|Y|No|22|3|2|80|1|9|2|2|4|2|4|4
;
run;
