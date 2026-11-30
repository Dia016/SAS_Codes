/* propcase*/
Data Task1;
	input Name $ M_Name $ S_Name $;
	a=Catx(' ', Propcase(Name), Propcase(M_name), Propcase(S_name));
	b=substr(propcase(name), 1 , 1) ||' '|| substr(M_name, 1, 1) 
		||' '||substr(s_name, 1, 1);
	datalines;
Kamirreddy jagan reddy
Aditya desh pande
ankit patel rathod
arya sakpal
gayatri patarphekar
;
run;
proc print data=Task1;
run;

data name;
	input NAME & $ 25.;
	a=PROPCASE(NAME);
	datalines;
Kamirreddy jagan reddy
Aditya desh pande
ankit patel rathod
arya sakpal
gayatri patarphekar
;
run;



proc sort data=SASHELP.CLASS out=sorted;
	by SEX AGE;
run;

proc print data=sorted label split='_';
	id AGE;
	label name='name of the_student';
	sum _numeric_;
	by SEX;
run;



/* First & Last */
proc sort data=SASHELP.class out= last ;
by age ;
run ;
data unique_ last_ first_ dummy ;
set last ;
by age ;
* unique occurance ;
if last.age and first.age then output unique_;
if last.age then output last_ ;
if first.age then output first_ ;
else  output dummy ;
run;
proc print data=last_ ;
title1 'last occurance' ;
run;title1;
proc print data=first_;
title2 ' first occurance' ;
run; title2;
proc print data=unique_ ;
title3 'unique occrance' ;
run;title3;
proc print data=dummy ;
title4 'duplicates';
run;title4;


 
