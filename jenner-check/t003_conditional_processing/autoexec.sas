/* cap input rows for the captured run */
options obs=100;

/* the Orion practice library is not in this repo: a small stand-in library with the same column names */
libname orion ".";

data orion.sales;
   length Employee_ID 8 First_Name $ 12 Last_Name $ 15 Gender $ 1 Salary 8
          Job_Title $ 22 Country $ 2 Birth_Date 8 Hire_Date 8;
   format Birth_Date Hire_Date date9.;
   input Employee_ID First_Name $ Last_Name $ Gender $ Salary Job_Title & Country $ Birth_Date :date9. Hire_Date :date9.;
datalines;
120102 Tom Zhou M 108255 Sales Manager  AU 11AUG1969 01JUN1993
120103 Wilson Dawes M 87975 Sales Manager  AU 22JAN1949 01JAN1974
120121 Irenie Elvish F 26600 Sales Rep. II  AU 02AUG1944 01JAN1974
120122 Christina Ngan F 27475 Sales Rep. II  AU 27JUL1954 01JUL1978
120123 Kimiko Hotstone F 26190 Sales Rep. I  AU 28SEP1964 01OCT1985
120124 Lucian Daymond M 26480 Sales Rep. I  AU 13MAR1969 01JUN1979
120125 Fong Hofmeister M 32040 Sales Rep. IV  AU 20FEB1944 01FEB1990
120126 Satyakam Denny M 26780 Sales Rep. II  AU 18FEB1974 01OCT1992
120127 Sharryn Clarkson F 28100 Sales Rep. II  us 19JUN1974 01FEB1989
120128 Monica Kletschkus F 30890 Sales Rep. IV  US 21MAY1954 01JAN1991
120129 Alvin Roebuck M 30070 Sales Rep. III  US 15JAN1969 01OCT1996
120130 Kareen Billington F 24025 Sales Rep. I  UK 05JUL1959 01DEC1995
120131 Marcel Haskett M . Senior Sales Manager  UK 30NOV1964 01MAR2002
120132 Rosie Gaebler F 111850 Chief Sales Officer  UK 04MAR1949 01JAN2003
;
run;

data orion.staff;
   length Employee_ID 8 Salary 8 Birth_Date 8;
   format Birth_Date date9.;
   input Employee_ID Salary Birth_Date :date9.;
datalines;
120101 163040 18AUG1980
120104 46230 11JAN1973
120105 27110 22FEB1986
120106 28145 12MAY1976
120107 26970 29SEP1982
120108 29350 31DEC1960
;
run;

data orion.customer;
   length Customer_Name $ 22 Birth_Date 8;
   format Birth_Date date9.;
   input Customer_Name & Birth_Date :date9.;
datalines;
James Kvarniq  27JUN1978
Sandrina Stephano  09JUL1983
Cornelia Krahl  27FEB1978
Karen Ballinger  18OCT1983
Elizabeth Myers  07MAR1975
Markus Sepke  17FEB1988
;
run;

data orion.customer_dim;
   length Customer_ID 8 Customer_Name $ 22 Customer_FirstName $ 12 Customer_LastName $ 15
          Customer_Gender $ 1 Customer_Country $ 2 Customer_Group $ 30 Customer_Age_Group $ 12
          Customer_Type $ 36 Customer_BirthDate 8 Customer_Age 8;
   format Customer_BirthDate date9.;
   infile datalines dlm='|';
   input Customer_ID Customer_FirstName $ Customer_LastName $ Customer_Gender $ Customer_Country $
         Customer_Group $ Customer_Age_Group $ Customer_Type $ Customer_BirthDate :date9. Customer_Age;
   Customer_Name = catx(' ', Customer_FirstName, Customer_LastName);
datalines;
5|Cornelia|Krahl|F|DE|Orion Club members|15-30 years|Orion Club members low activity|27FEB1990|21
11|Elke|Wallstab|F|DE|Orion Club Gold members|15-30 years|Orion Club Gold members high activity|18OCT1990|21
12|David|Black|M|AU|Orion Club members|15-30 years|Orion Club members medium activity|07MAR1993|21
13|Markus|Sepke|M|US|Orion Club members|31-45 years|Orion Club members high activity|17FEB1971|40
14|Tulio|Devereaux|M|US|Internet/Catalog Customers|61-75 years|Internet/Catalog Customers|12NOV1940|71
15|Robyn|Klem|F|AU|Orion Club members|46-60 years|Orion Club members low activity|31MAY1960|51
16|Sandrina|Stephano|F|US|Orion Club members|15-30 years|Orion Club members medium activity|09JUL1998|22
;
run;

data orion.nonsales;
   length Employee_ID 8 First $ 12 Last $ 15 Gender $ 1;
   input Employee_ID First $ Last $ Gender $;
datalines;
120101 Patrick Lu M
120104 Kareen Billington F
120105 Liz Nguyen F
120106 Kenneth Chen M
120107 Michael Dawes U
;
run;

data orion.country;
   length Country $ 2 Country_Name $ 20;
   input Country $ Country_Name &;
datalines;
AU Australia
UK United Kingdom
US United States
;
run;
