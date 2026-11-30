/* calculates summary statistics */
proc means data=sashelp.cars;
var  MPG_Highway Length Invoice; *must ne numeric*;
run;

/* examines extereme values */
proc univariate data=sashelp.cars;
var  MPG_Highway Length Invoice; *must ne numeric*;
run;

/* list unique values and freq */
proc freq data=sashelp.cars;
tables   DriveTrain Model Type;
run;
