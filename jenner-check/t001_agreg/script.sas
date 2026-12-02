%macro agreg;
%do  i = 1998 %to 2012;

data in.Y&i; set in.Y&i;
VU = v/q;
run;
proc sort data = in.Y&i;
by i j;
run;

proc means data = in.Y&i noprint;
by i j; var q; output out = agreg&i sum = sum_q; run;

data in.Y&i; merge in.Y&i agreg&i;
by i j;
pond = q/sum_q;
drop sum_q;
run;

proc means data = in.Y&i noprint; 
by i j; weight pond;
output out = in.agreg&i sum(q)= sum_q mean(vu) = mean_vu; run;
%end;
%mend;

%agreg
