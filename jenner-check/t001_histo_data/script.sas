* Fictive historical data for the first agent (from application_CRM2dim.sas);
* 10 observations at dose level 5 for the first agent and dose level 0 for the;
* second agent, with 2 toxicities. Adapted verbatim from the Oncostat CRM2dim;
* worked example.;
data histo_data(drop=i);
	do i=1 to 8;
		patid=i;si=5;tj=0;y=0;
		output;
	end;
	do i=1 to 2;
		patid=8+i;si=5;tj=0;y=1;
		output;
	end;
run;

proc print noobs;run;
