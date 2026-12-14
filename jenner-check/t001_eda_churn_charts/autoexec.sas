libname churn ".";
options obs=100; /* cap input rows for the captured run */

data churn.customer_churn;
  length gender $6 Partner Dependents PhoneService PaperlessBilling Churn $3 MultipleLines OnlineSecurity OnlineBackup DeviceProtection TechSupport StreamingTV $20 InternetService $12 Contract $16 PaymentMethod $26;
  input gender $ SeniorCitizen Partner $ Dependents $ tenure PhoneService $ MultipleLines :$20. InternetService $ OnlineSecurity :$20. OnlineBackup :$20. DeviceProtection :$20. TechSupport :$20. StreamingTV :$20. Contract :$16. PaperlessBilling $ PaymentMethod :$26. MonthlyCharges TotalCharges Churn $;
  datalines;
Male 1 No Yes 31 Yes Yes Fiber_optic Yes Yes No No No Two_year Yes Mailed_check 73.34 2273.54 No
Male 0 Yes Yes 67 No No Fiber_optic No No No No No Month-to-month No Electronic_check 55.09 3691.03 Yes
Female 1 No No 64 No No_phone_service No No Yes No Yes No Two_year Yes Bank_transfer 39.53 2529.92 No
Male 1 No Yes 14 Yes Yes No No Yes No Yes No Month-to-month Yes Bank_transfer 84.24 1179.36 No
Male 0 No No 54 No No_phone_service DSL Yes No Yes Yes Yes Two_year Yes Mailed_check 98.55 5321.7 No
Male 0 No No 38 No No Fiber_optic No No No Yes No One_year Yes Bank_transfer 74.94 2847.72 No
Female 0 No No 34 Yes Yes No Yes Yes No No No Two_year No Bank_transfer 66.9 2274.6 No
Male 1 No No 3 No No_phone_service No No Yes No Yes No One_year No Bank_transfer 73.04 219.12 No
Male 0 No Yes 14 No No Fiber_optic Yes No Yes Yes No One_year Yes Credit_card 89.5 1253.0 No
Male 1 No Yes 22 Yes No No Yes No Yes No No Two_year Yes Bank_transfer 27.2 598.4 No
Female 1 No No 54 No Yes No No Yes No Yes Yes Month-to-month No Credit_card 46.27 2498.58 No
Female 1 No Yes 29 Yes No_phone_service Fiber_optic Yes Yes Yes Yes Yes One_year Yes Electronic_check 22.91 664.39 No
Female 0 Yes No 16 Yes No_phone_service DSL No Yes No No Yes One_year Yes Mailed_check 35.46 567.36 Yes
Female 0 Yes No 16 No No Fiber_optic Yes No No Yes No One_year Yes Electronic_check 35.42 566.72 No
Male 1 Yes Yes 6 No Yes DSL No Yes No No No Two_year No Bank_transfer 31.22 187.32 Yes
Male 0 No Yes 43 Yes No Fiber_optic No No Yes No Yes One_year No Bank_transfer 58.58 2518.94 No
Male 0 No Yes 54 No No Fiber_optic Yes Yes No No No Month-to-month No Electronic_check 61.48 3319.92 No
Male 1 Yes Yes 68 No No DSL No Yes Yes Yes No Month-to-month Yes Bank_transfer 91.32 6209.76 No
Male 1 No No 16 Yes No No Yes Yes Yes Yes No Two_year Yes Electronic_check 22.29 356.64 No
Female 1 No No 24 No Yes No No Yes No Yes No Two_year Yes Credit_card 78.14 1875.36 No
Male 1 Yes Yes 67 Yes Yes No No No Yes Yes No Month-to-month Yes Bank_transfer 81.7 5473.9 No
Female 1 No Yes 69 No No Fiber_optic No No Yes Yes No Month-to-month No Credit_card 105.81 7300.89 No
Female 0 No Yes 19 No No_phone_service DSL No Yes No Yes Yes Two_year Yes Mailed_check 57.66 1095.54 No
Female 0 Yes Yes 31 No No DSL No Yes No Yes Yes Month-to-month Yes Bank_transfer 100.12 3103.72 No
Female 1 Yes Yes 38 No Yes Fiber_optic No No Yes Yes No One_year Yes Bank_transfer 23.25 883.5 Yes
Female 0 No No 36 Yes No_phone_service No No No No No No Month-to-month No Electronic_check 26.86 966.96 No
Female 0 Yes Yes 66 No No_phone_service Fiber_optic Yes Yes Yes No No Two_year No Mailed_check 51.69 3411.54 No
Male 0 Yes No 40 No No Fiber_optic No No Yes Yes Yes One_year No Mailed_check 90.4 3616.0 No
Female 1 No Yes 66 No Yes DSL Yes No Yes Yes Yes Month-to-month Yes Credit_card 51.87 3423.42 No
Male 0 No Yes 51 Yes No_phone_service DSL Yes No No No Yes One_year No Credit_card 93.42 4764.42 No
Female 1 Yes Yes 40 Yes No No Yes No Yes No Yes Month-to-month Yes Electronic_check 77.03 3081.2 No
Female 0 Yes No 57 Yes No_phone_service DSL Yes No Yes Yes No Two_year Yes Bank_transfer 30.04 1712.28 No
Male 0 Yes Yes 45 No No DSL Yes No Yes No No Month-to-month Yes Credit_card 82.52 3713.4 Yes
Female 1 No Yes 26 No No No No No Yes No No Two_year No Credit_card 83.53 2171.78 No
Female 1 No No 5 No No DSL Yes No No Yes No Two_year Yes Mailed_check 84.77 423.85 Yes
Male 0 Yes Yes 22 Yes Yes Fiber_optic Yes Yes Yes No No One_year No Electronic_check 72.61 1597.42 No
Male 1 No Yes 7 Yes No DSL No No Yes Yes No Two_year Yes Bank_transfer 41.53 290.71 No
Female 1 No No 7 No No No No Yes No No No Month-to-month Yes Credit_card 92.67 648.69 No
Male 0 Yes Yes 1 No No DSL No Yes No No No One_year Yes Credit_card 29.43 29.43 Yes
Female 0 No Yes 51 No No_phone_service Fiber_optic No Yes No No Yes One_year No Credit_card 27.9 1422.9 No
  ;
run;
