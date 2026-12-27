/* Accessing a SAS Library - snippets (from P1_AccessingData.sas) */

/* path pointed at the current folder of the run */
%let path=.;
libname orion "&path";

/* Browsing a Library */
proc contents data=orion._all_;
run;
proc contents data=orion._all_ nods;
run;

/* Viewing a Data Set with PROC PRINT */
proc print data=orion.country;
run;

/* Viewing the Descriptor Portion of a Data Set */
proc contents data=orion.sales;
run;
/* Viewing the Data Portion of a SAS Data Set */
proc print data=orion.sales;
run;
