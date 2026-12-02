%macro dum;
%do i = 1999 %to 2012;
data in.final; set in.final;
if annee = &i then dum&i = 1 ; else dum&i = 0;
run;
%end;
%mend;

%dum;

proc reg data = in.final;
model x = l_pib_i l_pib_j contig comlang_off comlang_ethno colony comcol dist dum1999 dum2000 dum2001 dum2002 dum2003
dum2004 dum2005 dum2006 dum2007 dum2008 dum2009 dum2010 dum2011 dum2012;
plot x*l_pib_i;
output out = resid_predict p = prev r = resid; 
run;quit;


