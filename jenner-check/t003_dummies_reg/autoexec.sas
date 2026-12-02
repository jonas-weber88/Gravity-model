/* cap input rows for the captured run */
options obs=100;
/* the script's "in" library points at the current directory */
libname in ".";
/* stand-in for the merged gravity table in.final: 6 country pairs x 15 years */
data in.final;
  do annee = 1998 to 2012;
    do p = 1 to 6;
      l_pib_i = 20 + mod(p*3 + annee, 7)/2;
      l_pib_j = 21 + mod(p*5 + annee*2, 9)/3;
      contig = (mod(p,2) = 0);
      comlang_off = (mod(p,3) = 0);
      comlang_ethno = (mod(p+annee,4) = 0);
      colony = (p = 1 or p = 5);
      comcol = (p = 4);
      dist = 500 + p*800 + mod(annee,5)*13;
      x = 1000 + 40*l_pib_i + 30*l_pib_j - 0.2*dist + 300*contig + 150*comlang_off + 20*mod(p*annee,7);
      output;
    end;
  end;
  drop p;
run;
