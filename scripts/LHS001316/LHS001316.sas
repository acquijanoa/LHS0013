%let homepath = <INSERT THE PATH TO THE ROOT FOLDER>;
%let job = LHS001316;
proc printto log = "&homepath./scripts/&job./&job._&sysdate..log" 
			print = "&homepath./scripts/&job./&job._&sysdate..lst" new;
run; 

/*
	Program name: LHS001316.sas	

	Description: Batch-submit DHS 2010 analytic pipeline (LHS001311-LHS001315).
				 Run LHS001310 first to create lhs001310_24aug25 in data/derived (or edit
				 the _24aug25 stems in jobs 311-315 to match your run date).

	Version: SAS 9.4

	Order: 311 MI -> 312 person-months -> 313 Table 3 (log hazard) -> 314 hazard ratios -> 315 Table 2 descriptives

*/
%include "&homepath./scripts/LHS001311/LHS001311.sas";
%include "&homepath./scripts/LHS001312/LHS001312.sas";
%include "&homepath./scripts/LHS001313/LHS001313.sas";
%include "&homepath./scripts/LHS001314/LHS001314.sas";
%include "&homepath./scripts/LHS001315/LHS001315.sas";

proc printto; run;
