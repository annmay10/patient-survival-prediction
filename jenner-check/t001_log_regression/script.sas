
*\ Data set was obtained from the UCI Machine Learning Repository:

*\https://archive.ics.uci.edu/ml/datasets/Heart+failure+clinical+records;

data heartf;
	input age anaemia creatinine_p diab eject_f hbp plat serum_c serum_s sex smk 
		time Death_E;
	datalines;
40 0 100 0 20 0 150000 0.6 125 1 1 4 1
47 1 137 0 31 0 163591 2.3 130 0 0 33 0
54 0 174 1 42 0 177182 1.0 135 0 0 62 0
61 1 211 1 53 1 190773 2.7 140 1 0 91 1
68 0 248 0 64 1 204364 1.4 125 0 0 120 0
75 1 285 0 30 1 217955 3.1 130 0 1 149 0
82 0 322 1 41 0 231546 1.8 135 1 0 178 0
89 1 359 1 52 0 245137 3.5 140 0 0 207 1
41 0 396 0 63 0 258728 2.2 125 0 0 236 0
48 1 433 0 29 1 272319 0.9 130 1 0 265 0
55 0 470 1 40 1 285910 2.6 135 0 1 14 1
62 1 507 1 51 1 299501 1.3 140 0 0 43 0
69 0 544 0 62 0 313092 3.0 125 1 0 72 1
76 1 581 0 28 0 326683 1.7 130 0 0 101 0
83 0 618 1 39 0 340274 3.4 135 0 0 130 1
90 1 655 1 50 1 353865 2.1 140 1 1 159 0
42 0 692 0 61 1 367456 0.8 125 0 0 188 0
49 1 729 0 27 1 381047 2.5 130 0 0 217 0
56 0 766 1 38 0 394638 1.2 135 1 0 246 0
63 1 803 1 49 0 158229 2.9 140 0 0 275 1
70 0 840 0 60 0 171820 1.6 125 0 1 24 1
77 1 877 0 26 1 185411 3.3 130 1 0 53 0
84 0 914 1 37 1 199002 2.0 135 0 0 82 0
91 1 951 1 48 1 212593 0.7 140 0 0 111 0
43 0 988 0 59 0 226184 2.4 125 1 0 140 1
50 1 125 0 25 0 239775 1.1 130 0 1 169 0
57 0 162 1 36 0 253366 2.8 135 0 0 198 1
64 1 199 1 47 1 266957 1.5 140 1 0 227 0
71 0 236 0 58 1 280548 3.2 125 0 0 256 1
78 1 273 0 24 1 294139 1.9 130 0 0 5 0
85 0 310 1 35 0 307730 0.6 135 1 1 34 1
92 1 347 1 46 0 321321 2.3 140 0 0 63 1
44 0 384 0 57 0 334912 1.0 125 0 0 92 0
51 1 421 0 23 1 348503 2.7 130 1 0 121 0
58 0 458 1 34 1 362094 1.4 135 0 0 150 0
65 1 495 1 45 1 375685 3.1 140 0 1 179 1
72 0 532 0 56 0 389276 1.8 125 1 0 208 0
79 1 569 0 22 0 152867 3.5 130 0 0 237 0
86 0 606 1 33 0 166458 2.2 135 0 0 266 0
93 1 643 1 44 1 180049 0.9 140 1 0 15 1
45 0 680 0 55 1 193640 2.6 125 0 1 44 1
52 1 717 0 21 1 207231 1.3 130 0 0 73 0
59 0 754 1 32 0 220822 3.0 135 1 0 102 1
66 1 791 1 43 0 234413 1.7 140 0 0 131 0
73 0 828 0 54 0 248004 3.4 125 0 0 160 1
80 1 865 0 20 1 261595 2.1 130 1 1 189 0
87 0 902 1 31 1 275186 0.8 135 0 0 218 0
94 1 939 1 42 1 288777 2.5 140 0 0 247 1
46 0 976 0 53 0 302368 1.2 125 1 0 276 0
53 1 113 0 64 0 315959 2.9 130 0 0 25 0
60 0 150 1 30 0 329550 1.6 135 0 1 54 0
67 1 187 1 41 1 343141 3.3 140 1 0 83 1
74 0 224 0 52 1 356732 2.0 125 0 0 112 0
81 1 261 0 63 1 370323 0.7 130 0 0 141 0
88 0 298 1 29 0 383914 2.4 135 1 0 170 1
40 1 335 1 40 0 397505 1.1 140 0 1 199 0
47 0 372 0 51 0 161096 2.8 125 0 0 228 1
54 1 409 0 62 1 174687 1.5 130 1 0 257 0
61 0 446 1 28 1 188278 3.2 135 0 0 6 1
68 1 483 1 39 1 201869 1.9 140 0 0 35 1
;
run;

proc univariate data=heartf;
	var age plat creatinine_p;
	histogram age plat creatinine_p;
	probplot age plat creatinine_p;
	ods select Histogram ProbPlot;
run;

proc univariate data=heartf normal;
	var age plat creatinine_p;
	histogram age plat creatinine_p /normal;
	ods select Histogram GoodnessOfFit TestsForNormality;
run;

proc corr data=heartf;
	var creatinine_p plat serum_c serum_s eject_f time age;
	with Death_E;
run;

/*smoking x death*/
proc freq data=heartf;
	tables smk*Death_E/chisq exact nocol norow;
run;

/*anaemia x death*/
proc freq data=heartf;
	tables anaemia*Death_E/chisq exact nocol norow;
run;

/*diabetes x death*/
proc freq data=heartf;
	tables Death_E*diab/chisq exact nocol norow;
run;

/*high bp x death*/
proc freq data=heartf;
	tables hbp*Death_E/chisq exact nocol norow;
run;

/*sex x death*/
proc freq data=heartf;
	tables sex*Death_E/chisq exact nocol norow;
run;

/*  */
/* proc corr data=heartf; */
/*    var creatinine_p plat serum_c serum_s eject_f time age; */
/*    with Death_E; */
/* run; */
/*continuous variables x death*/
proc means data=heartf N MEAN STD T PRT MAXDEC=2;
	class Death_E;
	var creatinine_p plat serum_c serum_s eject_f time age;
run;

/* serum_c serm_s eject_f time age */
proc logistic data=heartf;
	model Death_E=serum_c serum_s eject_f time age;
	ods select ClassLevelInfo OddsRatios ParameterEstimates GlobalTests ModelInfo 
		FitStatistics;
run;

* use backward selection on all main effects with same coding as before;

proc logistic data=heartf;
	model Death_E=serum_c serum_s eject_f time age/selection=backward;
	ods select ClassLevelInfo OddsRatios ParameterEstimates GlobalTests ModelInfo 
		FitStatistics;
run;

proc genmod data=heartf;
	model Death_E = serum_c eject_f time age/
	dist = bin link = logit type1 type3;
	ods select ModelInfo ModelFit ParameterEstimates Type1 ModelANOVA;
run;

proc logistic data=heartf desc;
	model Death_E=serum_c eject_f time age;
	output predprobs=individual out=death_out1;
	ods select ClassLevelInfo OddsRatios ParameterEstimates GlobalTests ModelInfo 
		FitStatistics;
run;

proc freq data=death_out1;
    tables Death_E * _into_/ nocol norow;
run;
