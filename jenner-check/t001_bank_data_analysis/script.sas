/***********************************************************************************

Bank Data Analysis

************************************************************************************/

/*1. Create a permanent library called project1 */
libname project1 ".";

/* bundled sample of bankData.txt (same ';'-delimited layout) read with a DATA step */
data copy_bankdata;
	infile datalines dsd dlm=';' truncover;
	length age 8 job $ 16 marital $ 10 education $ 24 default $ 8 housing $ 8 loan $ 8 contact $ 10 month $ 4 day_of_week $ 4 duration 8 campaign 8 pdays 8 previous 8 poutcome $ 14 emp_var_rate 8 cons_price_idx 8 cons_conf_idx 8 euribor3m 8 nr_employed 8 y $ 4;
	input age job marital education default housing loan contact month day_of_week duration campaign pdays previous poutcome emp_var_rate cons_price_idx cons_conf_idx euribor3m nr_employed y;
	datalines;
76;"retired";"married";"university.degree";"no";"no";"yes";"cellular";"mar";"thu";167;9;999;0;"nonexistent";-1.8;92.843;-50;1.757;5099.1;"no"
88;"retired";"divorced";"basic.4y";"no";"yes";"no";"cellular";"mar";"wed";48;1;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"no"
88;"retired";"divorced";"basic.4y";"no";"yes";"no";"cellular";"mar";"wed";96;6;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"no"
88;"retired";"divorced";"basic.4y";"no";"yes";"no";"cellular";"mar";"wed";85;1;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"no"
88;"retired";"divorced";"basic.4y";"no";"yes";"yes";"cellular";"mar";"wed";103;3;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"no"
88;"retired";"divorced";"basic.4y";"no";"yes";"yes";"cellular";"mar";"wed";82;2;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"no"
95;"retired";"divorced";"basic.6y";"no";"no";"no";"cellular";"mar";"thu";85;1;999;0;"nonexistent";-1.8;92.843;-50;1.65;5099.1;"no"
80;"retired";"married";"basic.4y";"unknown";"yes";"no";"cellular";"mar";"mon";415;1;999;0;"nonexistent";-1.8;92.843;-50;1.52;5099.1;"no"
80;"retired";"married";"basic.4y";"unknown";"no";"no";"cellular";"mar";"mon";95;1;999;0;"nonexistent";-1.8;92.843;-50;1.52;5099.1;"no"
78;"retired";"married";"basic.4y";"no";"yes";"yes";"cellular";"apr";"tue";75;1;999;0;"nonexistent";-1.8;93.075;-47.1;1.405;5099.1;"no"
88;"retired";"divorced";"basic.4y";"no";"no";"no";"cellular";"mar";"wed";266;2;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"yes"
88;"retired";"divorced";"basic.4y";"no";"yes";"yes";"cellular";"mar";"wed";796;5;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"yes"
88;"retired";"divorced";"basic.4y";"no";"yes";"no";"cellular";"mar";"wed";126;1;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"yes"
88;"retired";"divorced";"basic.4y";"no";"no";"no";"cellular";"mar";"wed";323;1;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"yes"
88;"retired";"divorced";"basic.4y";"no";"yes";"no";"cellular";"mar";"wed";101;7;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"yes"
88;"retired";"divorced";"basic.4y";"no";"yes";"no";"cellular";"mar";"wed";188;3;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"yes"
88;"retired";"divorced";"basic.4y";"no";"no";"no";"cellular";"mar";"wed";203;2;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"yes"
88;"retired";"divorced";"basic.4y";"no";"yes";"no";"cellular";"mar";"wed";101;1;999;0;"nonexistent";-1.8;92.843;-50;1.663;5099.1;"yes"
77;"retired";"divorced";"unknown";"no";"yes";"no";"cellular";"mar";"tue";178;1;999;0;"nonexistent";-1.8;92.843;-50;1.614;5099.1;"yes"
80;"management";"divorced";"professional.course";"unknown";"yes";"no";"cellular";"mar";"tue";158;2;999;0;"nonexistent";-1.8;92.843;-50;1.51;5099.1;"yes"
56;"housemaid";"married";"basic.4y";"no";"no";"no";"telephone";"may";"mon";261;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
57;"services";"married";"high.school";"unknown";"no";"no";"telephone";"may";"mon";149;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
37;"services";"married";"high.school";"no";"yes";"no";"telephone";"may";"mon";226;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
40;"admin.";"married";"basic.6y";"no";"no";"no";"telephone";"may";"mon";151;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
56;"services";"married";"high.school";"no";"no";"yes";"telephone";"may";"mon";307;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
45;"services";"married";"basic.9y";"unknown";"no";"no";"telephone";"may";"mon";198;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
59;"admin.";"married";"professional.course";"no";"no";"no";"telephone";"may";"mon";139;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
41;"blue-collar";"married";"unknown";"unknown";"no";"no";"telephone";"may";"mon";217;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
24;"technician";"single";"professional.course";"no";"yes";"no";"telephone";"may";"mon";380;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
25;"services";"single";"high.school";"no";"yes";"no";"telephone";"may";"mon";50;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
41;"blue-collar";"married";"unknown";"unknown";"no";"no";"telephone";"may";"mon";55;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
25;"services";"single";"high.school";"no";"yes";"no";"telephone";"may";"mon";222;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
29;"blue-collar";"single";"high.school";"no";"no";"yes";"telephone";"may";"mon";137;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
57;"housemaid";"divorced";"basic.4y";"no";"yes";"no";"telephone";"may";"mon";293;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
35;"blue-collar";"married";"basic.6y";"no";"yes";"no";"telephone";"may";"mon";146;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
54;"retired";"married";"basic.9y";"unknown";"yes";"yes";"telephone";"may";"mon";174;1;999;0;"nonexistent";1.1;93.994;-36.4;4.857;5191;"no"
;
run;

proc contents data=copy_bankdata varnum;
run;

/*3.Create a permanent dataset/copy of the above dataset. */
data project1.bankdata;
	set work.copy_bankdata;
	drop emp_var_rate cons_conf_idx cons_price_idx euribor3m nr_employed;
	label age="Customer age" job="type of job " marital="marital status" 
		education="educational qualification" default="credit in default" 
		housing="housing loan" loan="personal loan" 
		contact="contact communication type " month="last contact month of year" 
		day_of_week="last contact day of the week " 
		duration="last contact duration, in seconds" campaign="number of contacts performed during this campaign and for this client" pdays=" number of days passed by after the client was last contacted from a previous campaign " previous="number of contacts performed before this campaign and for this client" 
		poutcome="outcome of the previous marketing campaign" 
		y="subscribtion to a term deposit";
	rename y=term_deposit;
	Title "Updated Bank Data";
	where age >75 and not(job="unknown");
run;

/*4.1 Sort the data by the marital and housing by desc where term_deposit="yes" */
proc sort data=project1.bankdata out=project1.bds;
	by marital descending housing;
	where term_deposit="yes";
run;

/*4.2 Print variables marital, housing, age, and duration with labels*/
proc print data=project1.bankdata noobs label;
	var marital housing age duration;
	label marital="Marital status" housing="Housing loan" age="Customer age" 
		duration="Last Contact Duration";
	Title "Sorted bank data";
run;

/*5.Create a 3-way contingency table where poutcome="nonexistent" */
proc freq data=project1.bankdata;
	table marital*poutcome*housing/nocum nopercent out=project1.contingency_table;
	title"3 way Contingency table";
	where poutcome="nonexistent";
run;

/*6.find mean median min max q1 q3 n for age and duration only for every combination of the marital loan*/
proc means data=project1.bankdata mean median min max q1 q3 n;
	var age duration;
	class marital loan;
	Title"Summary statistics for age and duration for every combination of the marital loan";
run;

/*7.create multiple side-by-side bar plots of the marital status variable */
ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=PROJECT1.BANKDATA;
	title height=8pt "Bar-Plots for marital";
	vbar marital / fillattrs=(color=CX3870c4 transparency=0.5);
	xaxis discreteorder=data;
	yaxis grid;
run;

ods graphics / reset;
title;

/*8.create a histogram of the age variable */
proc univariate data=project1.bankdata noprint;
	histogram age/kernel;
	where term_deposit="yes";
	Title"Histogram for age when Term Deposit =yes ";
run;


ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=PROJECT1.BANKDATA;
	title height=14pt "Histogram for age when Term Deposit =yes";
	histogram age / scale=count;
	density age / type=Kernel;
	xaxis grid;
	yaxis grid;
run;

ods graphics / reset;
title;

/*9.create boxplots of the duration variable */

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=PROJECT1.BANKDATA;
	title height=14pt "Box plot for duration";
	vbox duration / category=term_deposit boxwidth=0.3 
		fillattrs=(transparency=0.25);
	xaxis discreteorder=data valuesrotate=diagonal;
	yaxis grid;
run;

ods graphics / reset;
title;

/*10.create scatter plots of the age and duration  with regression lines overlayed. */

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=PROJECT1.BANKDATA;
	title height=14pt "scatter plots of the age and duration";
	scatter x=age y=term_deposit / group=marital;
	xaxis grid;
	yaxis grid;
	refline "no" / axis=y lineattrs=(thickness=2 color=green) discreteoffset=0.5 
		label labelattrs=(color=green);
run;

ods graphics / reset;
title;


