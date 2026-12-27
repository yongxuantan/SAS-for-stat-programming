* macro to drop working dataset if it exist ;
* tmpData: name of working dataset ;
%macro checkDrop(tmpData);
%if %SYSFUNC(exist(&tmpData)) %then %do;
    proc sql;
    drop table &tmpData;
    quit;
%end; 
%mend;

data work.scratch;
  x=1;
run;
%checkDrop(work.scratch);
%checkDrop(work.not_there);
proc sql;
  select count(*) as n_scratch from dictionary.tables
  where libname='WORK' and memname='SCRATCH';
quit;
