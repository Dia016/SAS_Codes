/* mock rows with the shape of pg1.storm_summary */
libname pg1 "%sysfunc(pathname(work))";
data pg1.storm_summary;
	input Basin $ Name $ StartDate :date9. EndDate :date9. MaxWindMPH MinPressure;
	format StartDate EndDate date9.;
	datalines;
NA IRMA 30AUG2017 12SEP2017 185 914
NA MARIA 16SEP2017 30SEP2017 175 908
NA OLD 01JAN1990 05JAN1990 160 920
SP WINSTON 07FEB2016 21FEB2016 185 884
SP FANTALA 11APR2016 23APR2016 160 910
SP SMALL 01MAR2010 05MAR2010 100 980
;
run;

/* CREATE THE MACRA VARIABLE */
%let WindSpeed=156;
%let BasinCode=NA;
%let Date=01Jan2000;
proc print data=pg1.storm_summary;
where MaxWindMPH>=&WindSpeed and Basin="&Basincode" and StartDate>="&Date"d;
var Basin Name StartDate EndDate MaxWindMPH ;
run;

proc means data=pg1.storm_summary;
where MaxWindMPH>=&WindSpeed and Basin="&Basincode" and StartDate>="&Date"d;
var MaxWindMPH MinPressure;
run;

%let WindSpeed=156;
%let BasinCode=SP;
%let Date=01Jan2000;
proc print data=pg1.storm_summary;
where MaxWindMPH>=&WindSpeed and Basin="&Basincode" and StartDate>="&Date"d;
var Basin Name StartDate EndDate MaxWindMPH ;
run;

proc means data=pg1.storm_summary;
where MaxWindMPH>=&WindSpeed and Basin="&Basincode" and StartDate>="&Date"d;
var MaxWindMPH MinPressure;
run;

proc freq data=pg1.storm_summary;
where MaxWindMPH>=&WindSpeed and Basin="&Basincode" and StartDate>="&Date"d;
tables MaxWindMPH MinPressure;
run;
