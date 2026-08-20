/*	mylib: mock library standing in for the author's local "sashelp" export target
	(originally hardcoded to C:\Users\luigi\...\sashelp\ in macro_save_tables.sas).
	Two small tables are built with DATALINES so the macro's own logic —
	the dictionary.tables lookup, the %do loop, and the proc export call —
	runs unmodified against real data.						*/

data mylib_docenti;
	infile datalines delimiter=',';
	input Cognome $ Nome $ Materia $;
datalines;
DiBiase,Luigi,SAS Base
Fuoco,Luca,SAS Macro
Tavone,Antonella,Visual Analytics
;
run;

data mylib_corsi;
	infile datalines delimiter=',';
	input Corso $ Ore;
datalines;
SASBase,40
SASMacro,24
SQL,16
;
run;

libname mylib '.';

data mylib.docenti;
	set mylib_docenti;
run;

data mylib.corsi;
	set mylib_corsi;
run;

proc sql;
	select memname
	from dictionary.tables
	where libname='MYLIB';
quit;

%macro sashelp2excel(lib);

	proc sql;
			select memname into :tab1-
			from dictionary.tables
			where libname= upcase("&lib");

			select count(distinct(memname)) into :count
			from dictionary.tables
			where libname= upcase("&lib");
	quit;


	%do i=1 %to &count;

		%put --- &lib..&&tab&i.;

		proc export data= &lib..&&tab&i.
			dbms=csv
			outfile="./&&tab&i...csv"
			replace;

			%put --- &&tab&i. exported successfully.;
		run;




	%end;

%mend;


%sashelp2excel(mylib);
