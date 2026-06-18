* Toxicity tabulation by second-agent dose level over the accumulated trial;
* data (from application_CRM2dim.sas). y is the dose-limiting-toxicity flag;
* and tj is the dose level of the second agent. This cross-tabulation;
* summarises how observed toxicities are distributed across the levels of;
* the second agent in the dual-agent Bayesian CRM example.;
data current_data;
	input patid si tj y;
	cards;
	1 1	1  0
	2 1 1  0
	3 2	1  0
	4 2	1  0
	5 3 1  0
	6 3	1  0
	7 4 1  0
	8 4 1  0 
	9 5 1  0
	10 5 1 0
	11 6 1 0
	12 6 1 0
	13 4 2 0
	14 4 2 0
	15 5 2 1
	16 5 2 0
	17 3 3 0
	18 3 3 0
	19 4 3 0
	20 4 3 1
	;
run;

proc freq data=current_data;
	tables tj*y;
run;
