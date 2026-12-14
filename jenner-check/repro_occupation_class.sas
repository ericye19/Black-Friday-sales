/* Simulated purchases (100 rows) with the variable names of EricYeProject.sas.
   Occupation and Product_Category_1 are masked codes; the effect of each
   code is deliberately not a straight line in the code number. */
data DATA1;
  length Gender $1 Age $5 Stay_In_Current_City_Years $2;
  call streaminit(2023);
  array occ_eff[0:9] _temporary_ (0 3500 -2500 4500 -1000 2000 -4000 500 3000 -3000);
  array pc_eff[1:6] _temporary_ (-1500 2500 0 3000 -2000 1000);
  do i = 1 to 100;
    Gender = ifc(rand('uniform') < 0.7, 'M', 'F');
    Age = scan('0-17 18-25 26-35 36-45', floor(rand('uniform') * 4) + 1, ' ');
    Stay_In_Current_City_Years = put(floor(rand('uniform') * 3), 1.);
    Marital_Status = (rand('uniform') < 0.4);
    Occupation = floor(rand('uniform') * 10);
    Product_Category_1 = floor(rand('uniform') * 6) + 1;
    Product_Category_2 = floor(rand('uniform') * 4);
    Product_Category_3 = floor(rand('uniform') * 3);
    Purchase = round(9000 + occ_eff[Occupation] + pc_eff[Product_Category_1] + rand('normal') * 1200);
    output;
  end;
  drop i;
run;

title "As written: Occupation and Product_Category_1-3 fitted as numbers";
proc glm data=DATA1 order=freq;
  class Gender Age Stay_In_Current_City_Years;
  model Purchase=Gender Age Marital_Status Stay_In_Current_City_Years Occupation Product_Category_1 Product_Category_2 Product_Category_3;
run;
quit;

title "With the coded variables in CLASS";
proc glm data=DATA1 order=freq;
  class Gender Age Stay_In_Current_City_Years Occupation Product_Category_1 Product_Category_2 Product_Category_3;
  model Purchase=Gender Age Marital_Status Stay_In_Current_City_Years Occupation Product_Category_1 Product_Category_2 Product_Category_3;
run;
quit;
