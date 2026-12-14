/****** log transformation& create new variables******/
data x1;
set churn.train;
ln_tenure = log(tenure);
ln_tot_charge = log(totalcharges);
ln_mon_charge = log(monthlycharges);
totalcharge_tenure = totalcharges*tenure;
fiber_tenure = InternetService_Fiber_optic*tenure;
tv_tenure = StreamingTV_Yes*tenure;
paperless_tenure = paperlessbilling*tenure;
extra_service_count = StreamingTV_Yes + StreamingMovies_Yes + onlinesecurity_yes + onlinebackup_yes + deviceprotection_yes ;
run;

data x2;
set churn.test;
ln_tenure = log(tenure);
ln_tot_charge = log(totalcharges);
ln_mon_charge = log(monthlycharges);
totalcharge_tenure = totalcharges*tenure;
fiber_tenure = InternetService_Fiber_optic*tenure;
tv_tenure = StreamingTV_Yes*tenure;
paperless_tenure = paperlessbilling*tenure;
extra_service_count = StreamingTV_Yes + StreamingMovies_Yes + onlinesecurity_yes + onlinebackup_yes + deviceprotection_yes ;
run;

/* model one - demographic data only */
proc logistic data=x1 descending plots(only)=roc;
model Churn = seniorcitizen partner dependents;
run;
/* model two - demographic data  + account info */
proc logistic data=x1 descending plots(only)=roc;
model Churn = seniorcitizen paperlessbilling InternetService_Fiber_optic InternetService_No TechSupport_Yes StreamingTV_Yes StreamingMovies_Yes PaymentMethod_electronic_check;
run;
/* model two - demographic data  + account info + subscription info */
proc logistic data=x1 descending plots(only)=roc;
model Churn = seniorcitizen tenure paperlessbilling totalcharges InternetService_Fiber_optic InternetService_No TechSupport_Yes StreamingTV_Yes StreamingMovies_Yes Contract_One_year Contract_Two_year PaymentMethod_electronic_check;
run;

/* out of sample evaluation - scoring & confustion matrix*/
proc logistic data=x1 descending plots(only)=roc;
model Churn = seniorcitizen partner dependents;
score data=x2 out=pred_1;
run;
data pred_1; set pred_1;
if P_1 le 0.5 then churn_predict=0; else churn_predict=1;
run;
proc freq data=pred_1;
tables churn*churn_predict;
run;

proc logistic data=x1 descending plots(only)=roc;
model Churn = seniorcitizen tenure paperlessbilling totalcharges InternetService_Fiber_optic InternetService_No TechSupport_Yes StreamingTV_Yes StreamingMovies_Yes Contract_One_year Contract_Two_year PaymentMethod_electronic_check; 
score data=x2 out=pred_2;
run;
data pred_2; set pred_2;
if P_1 le 0.5 then churn_predict=0; else churn_predict=1;
run;
proc freq data=pred_2;
tables churn*churn_predict;
run;


