***************************************************;
*				FIRST. AND LAST.				  *;
***************************************************;

proc sort data=sashelp.class out=class_sorted;
	by sex;
run;

data class_sorted;
	set class_sorted;
	by sex;
	First = first.sex;
	Last = last.sex;
run;

proc print data=class_sorted noobs;
run;
