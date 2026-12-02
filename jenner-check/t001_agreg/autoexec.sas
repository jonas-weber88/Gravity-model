/* cap input rows for the captured run */
options obs=100;
/* the script's "in" library points at the current directory */
libname in ".";
/* stand-in for the BACI trade tables the script imports: columns i, j, q, v for each year */
%macro mockbaci;
%do y = 1998 %to 2012;
data in.Y&y;
  do i = 1 to 3;
    do j = 1 to 3;
      if i ne j then do;
        do k = 1 to 2;
          q = 5 + mod(i*7 + j*3 + k*5 + &y, 11);
          v = q * (10 + mod(i + 2*j + k, 5));
          output;
        end;
      end;
    end;
  end;
  keep i j q v;
run;
%end;
%mend;
%mockbaci
