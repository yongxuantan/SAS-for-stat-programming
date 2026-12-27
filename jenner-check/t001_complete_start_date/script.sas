* macro to populate missing portion of a start date ;
* for missing month and day, set to Jan 1st, for missing day, set to 1st ;
* invar: the source date variable ;
* outvar: the output date variable ;
%macro completeStartDate(invar,outvar);
	if length(strip(&invar))>10 then &outvar.=substr(strip(&invar),1,10);
	else if length(strip(&invar))=4 then &outvar.=substr(strip(&invar),1,4) || "-01-01";
	else if length(strip(&invar))=7 then &outvar.=substr(strip(&invar),1,7) || "-01";
	else &outvar.=strip(&invar);
%mend completeStartDate;

data work.ae;
  length aestdtc $25;
  input aestdtc $25.;
  datalines;
2021
2021-03
2021-03-15
2021-03-15T10:30
;
run;
data work.ae2;
  set work.ae;
  length start $10;
  %completeStartDate(aestdtc,start);
run;
proc print data=work.ae2; run;
