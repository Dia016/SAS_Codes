/* pg1 is the course library; a few rows stand in for its tables */
data storm_range;
	input Name $ wind1 wind2 wind3 wind4;
	datalines;
ALEX 40 55 60 45
BETA 35 50 70 65
CARL 80 90 100 85
;
run;

data cars_new;
set sashelp.cars;
where origin ne "USA";
profit=MSRP-Invoice;
Source="Non-UsCars";
format profit dollar10.;
keep Make Model MSRP Invoice profit Source;
run;
proc print data=cars_new(obs=10);
run;

data storm_wingavg;
	set storm_range;
	*Add assignment statements;
	WindAvh=mean(wind1, wind2, wind3, wind4);
	WindRange= range(wind1, wind2, wind3, wind4);
run;

/* Alternativly */
data storm_wingavg;
	set storm_range;
	*Add assignment statements;
	WindAvh=mean(wind1, wind2, wind3, wind4);
	WindRange= range(of wind1-wind4);
run;
proc print data=storm_wingavg;
run;
