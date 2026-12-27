/****************************************************
Lesson 9: Manipulating Data
*****************************************************/


/************************
1. Using SAS Functions */

/* Creating Variables by Using Functions */
DATA WORK.comp;
    SET orion.sales;
    Bonus=500; /* create a numeric constant variable */

    * Compensation=Salary+Bonus; /*opt1 - calculate value*/
    /* If one of these variables contains a missing value,
    the expression evaluates to missing,
    and a missing value is assigned to Compensation. */

    Compensation=SUM(Salary,Bonus); /*opt2 - use SAS sum function */
    /* The SUM function ignores missing values,
    so if an argument has a missing value,
    the result of the SUM function
    is the sum of the nonmissing values.*/

    BonusMonth=MONTH(Hire_Date); /* use SAS-date function*/
    /*  the MONTH function extracts the month of hire from Hire_Date
    and returns a number from 1 to 12. */
RUN;

/* SAS-date functions
date function:      value extracted:    value returned:
YEAR(SAS-date)      the year            a four-digit year
QTR(SAS-date)       the quarter         a num: 1 to 4
MONTH(SAS-date)     the month           a num: 1 to 12
DAY(SAS-date)       the day of M        a num: 1 to 31
WEEKDAY(SAS-date)   the day of W        a num: 1 to 7
                                        1=SUN, 2=MON,...
TODAY(), DATE() returns the current date
MDY(month,day,year) r. a date with numeric month, day, year
*/

PROC PRINT DATA=work.comp;
   VAR Employee_ID First_Name Last_Name
       Salary Bonus Compensation BonusMonth;
RUN;


/* Add a DROP statement to remove columns*/

/* The DROP statement is a compile-time-only statement.
SAS sets a drop flag for the dropped variables,
but the variables are in the PDV and, therefore,
are available for processing.*/

data work.comp;
   set orion.sales;
   DROP Gender Salary /* can drop Salary, even I use it
                        to calculate Compensation var*/
        Job_Title Country
        Birth_Date Hire_Date;
   Bonus=500;
   Compensation=sum(Salary,Bonus);
   BonusMonth=month(Hire_Date);
run;
PROC PRINT DATA=work.comp;
   VAR Employee_ID First_Name Last_Name
       Bonus Compensation BonusMonth;
RUN;

/*---PRACTICE 1---*/
DATA work.increase;
    SET   orion.staff;
    KEEP  Employee_ID Salary Birth_Date
          Increase NewSalary BdayQtr;
    Increase=Salary*0.1;
    NewSalary=SUM(Salary,Increase);
    BdayQtr=QTR(Birth_Date);

    FORMAT Salary Increase NewSalary comma8.;
          /*permanent format to display with commas */
RUN;
PROC PRINT DATA=work.increase LABEL noobs;
RUN;

/*---PRACTICE 2---*/
DATA work.birthday;
    SET   orion.customer;
    KEEP  Customer_Name Birth_Date Bday2012
          BdayDOW2012 Age2012;

    Bday2012=MDY(MONTH(Birth_Date),DAY(Birth_Date),2012);
    BdayDOW2012=WEEKDAY(Bday2012); /* day of the week of Bday2012*/
    Age2012=(Bday2012-Birth_Date)/365.25;

    FORMAT Bday2012 date9.
           Age2012 3. ;
          /* formats: date9. == e.g.09JUL2012, 3. == e.g.102 */
RUN;
PROC PRINT DATA=work.birthday noobs;
RUN;

/*---PRACTICE 3---*/
/* Practice: Using the CATX and INTCK Functions
to Create Variables*/
data work.employees;
   set orion.sales;
   FullName=catx(' ',First_Name,Last_Name);
   /*use the CATX function to create the new variable FullName,
   which is the combination of First_Name, a space,
   and Last_Name*/

   Yrs2012=intck('year',Hire_Date,'01JAN2012'd);
   /*use the INTCK function to create the new variable Yrs2012,
   which is the number of years between January 1, 2012,
   and Hire_Date*/

   FORMAT Hire_Date ddmmyy10.; /*date with a two-digit day, two-digit month, and a four-digit year*/
   LABEL Yrs2012='Years of Employment in 2012';
run;
PROC PRINT DATA=work.employees label;
   VAR FullName Hire_Date Yrs2012;
