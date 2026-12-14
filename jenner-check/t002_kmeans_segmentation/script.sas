/* combining training and test set*/
proc sql;
	create table churn.master as select * from churn.train union all select * 
		from churn.test;
quit;

/*scaling */
proc stdize data=churn.master out=churn.for_cluster method=RANGE;
   var MonthlyCharges TotalCharges tenure;
run;

/* try k = 2 to 6 */
%macro doFASTCLUS;
	%do k=2 %to 6;

		proc fastclus data=churn.for_cluster radius=0 replace=full maxclusters=&k
			out=churn.new_cluster&k;
			var MonthlyCharges TotalCharges tenure SeniorCitizen partner dependents;
		run;

		proc means data=churn.new_cluster&k;
			Class cluster;
			var churn MonthlyCharges TotalCharges tenure SeniorCitizen partner dependents;
			output out=churn.testtemp MEAN=m;
		run;

	%end;
%mend;

%doFASTCLUS;
