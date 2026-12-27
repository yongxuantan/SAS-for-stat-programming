* macro to delete working datasets ;
* dslist: the list of datasets to be deleted, separated by a space, " " ;
%macro removeWorkDS(dslist);
%if %length(&dslist)>0 %then %do;
	proc datasets lib=work memtype=data nolist;
		delete &dslist;
	quit; 
%end;
%mend removeWorkDS;

data work.a; x=1; run;
data work.b; x=2; run;
data work.keep; x=3; run;
%removeWorkDS(a b);
proc sql;
  select memname from dictionary.tables where libname='WORK' order by memname;
quit;
