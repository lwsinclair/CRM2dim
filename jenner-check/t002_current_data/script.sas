* Accumulated trial data for the dual-agent Bayesian CRM example;
* (from application_CRM2dim.sas). The start-up produced the combinations;
* (1,1)..(6,1),(4,2),(5,2),(3,3),(4,3) with one toxicity at (5,2) and one at;
* (4,3). si = dose level of first agent, tj = dose level of second agent,;
* y = toxicity indicator.;
data current_data;
	input patid si tj y;
	cards;
	1 1	1	0
	2 1 1	0
	3 2	1	0
	4 2	1	0
	5 3 1	0
	6 3	1	0
	7 4 1   0
	8 4 1   0 
	9 5 1   0
	10 5 1  0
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

proc print noobs;run;
