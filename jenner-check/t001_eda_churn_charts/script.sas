proc sgplot data=churn.customer_churn pctlevel=group;
vbar churn / stat=percent missing datalabel;
label Embarked = "Overall Churn Rate";
title "Churn Percent";
run;


PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR gender/ group = churn stat=percent missing ;
 TITLE 'Churn vs Gender';
RUN; 

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR SeniorCitizen/ group = churn stat=percent missing ;
 TITLE 'Churn vs SeniorCitizen';
RUN; 

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR Partner/ group = churn stat=percent missing ;
 TITLE 'Churn vs Partner';
RUN; 

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR Dependents/ group = churn stat=percent missing ;
 TITLE 'Churn vs Dependents';
RUN; 

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR PhoneService/ group = churn stat=percent missing ;
 TITLE 'Churn vs Multiplelines';
RUN;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR MultipleLines/ group = churn stat=percent missing ;
 TITLE 'Churn vs Multiplelines';
RUN;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR InternetService/ group = churn stat=percent missing ;
 TITLE 'Churn vs InternetService';
RUN;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR OnlineSecurity/ group = churn stat=percent missing ;
 TITLE 'Churn vs OnlineSecurity';
RUN;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR OnlineBackup/ group = churn stat=percent missing ;
 TITLE 'Churn vs OnlineBackup';
RUN;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR DeviceProtection/ group = churn stat=percent missing ;
 TITLE 'Churn vs DeviceProtection';
RUN;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR TechSupport/ group = churn stat=percent missing ;
 TITLE 'Churn vs TechSupport';
RUN;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR StreamingTV/ group = churn stat=percent missing ;
 TITLE 'Churn vs StreamingTV';
RUN;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR Contract/ group = churn stat=percent missing ;
 TITLE 'Churn vs Contract';
RUN;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR PaperlessBilling/ group = churn stat=percent missing ;
 TITLE 'Churn vs PaperlessBilling';
RUN;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR PaymentMethod/ group = churn stat=percent missing ;
 TITLE 'Churn vs PaymentMethod';
RUN;


proc sgplot data= churn.customer_churn;
vbox tenure/ category=churn group=churn attrid=myid;
title 'Churn vs Tenure';
run;
 
proc sgplot data= churn.customer_churn;
vbox MonthlyCharges/ category=churn group=churn attrid=myid;
title 'Churn vs MonthlyCharges';
run;

proc sgplot data= churn.customer_churn;
vbox TotalCharges/ category=churn group=churn attrid=myid;
title 'Churn vs TotalCharges';
run;

PROC SGPLOT DATA = churn.customer_churn pctlevel = group;
 VBAR SeniorCitizen/ group = Partner stat=percent missing ;
 TITLE 'SeniorCitizen vs Partner';
RUN; 
