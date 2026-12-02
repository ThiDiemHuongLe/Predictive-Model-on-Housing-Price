*-------------------------------*
|BAN210 - Predictive Analysis   |
|Work done by Thi Diem Huong Le |
|House Price Dataset            |
|Date 10th Dec 2022             | 
*-------------------------------*;

/*DATA UPLOADING------------------------------------------------------------------------------*/
/*Import dataset into Sas---------------------------------------------------------------------*/
data HousePrice;
infile datalines;
length House_Style $ 8 House_Style2 $ 8 Heating_QC $ 3 Central_Air $ 1 Garage_Type_2 $ 8 Foundation_2 $ 8 Masonry_Veneer $ 1 Lot_Shape_2 $ 9;
input PID SalePrice Lot_Area Overall_Qual Overall_Cond Year_Built Gr_Liv_Area Bedroom_AbvGr Fireplaces Garage_Area Mo_Sold Yr_Sold Basement_Area Full_Bathroom Half_Bathroom Total_Bathroom Deck_Porch_Area Age_Sold Season_Sold Overall_Qual2 Overall_Cond2 Log_Price Bonus House_Style $ House_Style2 $ Heating_QC $ Central_Air $ Garage_Type_2 $ Foundation_2 $ Masonry_Veneer $ Lot_Shape_2 $;
score = .;
if Garage_Type_2="." then Garage_Type_2="";
if Masonry_Veneer="." then Masonry_Veneer="";
if Lot_Shape_2="." then Lot_Shape_2="";
datalines;
1000 147224 11851 5 3 1959 1608 2 0 0 9 2008 648 3 0 3.0 217 49 1 0 0 11.8997 0 1.5Fin 1.5Fin Ex Y Attached BrkTil Y .
1001 186765 14179 7 9 1975 901 2 0 480 10 2008 595 3 0 3.0 292 33 2 1 1 12.1376 1 SFoyer SFoyer Ex Y Detached BrkTil Y Regular
1002 165519 6341 3 7 1989 1221 3 2 720 8 2009 1588 2 1 2.5 175 20 4 0 0 12.0168 1 2Story 2Story TA Y Detached PConc N Irregular
1003 209773 10737 7 7 1976 1137 4 2 576 8 2006 811 2 1 2.5 35 30 1 1 1 12.2538 1 1Story 1Story Gd Y . PConc N Regular
1004 271151 5965 8 4 1994 1434 3 0 720 12 2008 1082 3 1 3.5 126 14 4 1 1 12.5104 1 1.5Fin 1.5Fin Gd Y . PConc Y .
1005 236212 6359 6 4 1975 1925 2 0 520 11 2009 780 2 1 2.5 119 34 1 0 1 12.3725 1 2Story 2Story TA Y NA CBlock N Irregular
1006 177533 11521 5 6 1950 1098 4 0 640 8 2007 1594 2 1 2.5 205 57 1 0 0 12.0869 0 SLvl SLvl Ex Y Attached CBlock . .
1007 136971 8407 4 7 1957 1496 4 0 0 11 2010 709 1 0 1.0 129 53 3 0 0 11.8275 1 1Story 1Story Gd Y BuiltIn PConc Y Regular
1008 291232 8362 9 7 1981 1754 3 0 720 12 2007 1490 2 0 2.0 278 26 1 1 1 12.5819 1 2Story 2Story TA Y NA BrkTil N Regular
1009 280687 15047 9 9 1966 1861 2 0 576 7 2010 842 2 0 2.0 116 44 2 1 1 12.545 1 SLvl SLvl Gd Y . PConc N Irregular
1010 273733 6673 9 4 1967 1767 4 0 520 6 2009 896 3 1 3.5 104 42 4 1 1 12.5199 0 2Story 2Story Gd N BuiltIn BrkTil Y Irregular
1011 178595 11485 3 6 2003 2152 4 2 280 2 2009 1295 3 0 3.0 81 6 2 0 0 12.0929 0 1.5Fin 1.5Fin Ex Y NA BrkTil N Regular
1012 253166 12107 6 9 2001 2143 2 0 400 1 2008 1752 3 1 3.5 128 7 2 0 1 12.4418 1 1Story 1Story TA Y Attached BrkTil Y Irregular
1013 236891 13713 5 4 1966 1914 5 2 640 1 2009 768 1 1 1.5 225 43 2 0 0 12.3754 0 SLvl SLvl Ex Y . PConc . Irregular
1014 226807 8134 6 5 1989 2285 1 0 280 9 2010 1639 1 1 1.5 231 21 1 0 1 12.3319 0 1Story 1Story Gd N . BrkTil Y Irregular
1015 243717 12332 7 4 1988 1848 4 0 480 7 2010 1067 2 1 2.5 226 22 3 1 1 12.4038 0 1.5Fin 1.5Fin TA Y . CBlock N Irregular
1016 199667 12983 3 4 1963 2171 2 0 520 12 2007 750 1 1 1.5 220 44 4 0 0 12.2044 1 SFoyer SFoyer Gd Y Detached CBlock Y .
1017 240089 13392 5 3 1955 2278 1 0 576 2 2009 539 2 1 2.5 43 54 3 0 0 12.3888 1 1Story 1Story Ex Y NA CBlock N Regular
1018 316943 8003 9 6 1958 2478 1 1 640 1 2010 1029 2 0 2.0 45 52 3 1 1 12.6665 0 2Story 2Story TA Y Attached PConc N Regular
1019 194316 6793 5 4 2005 1049 3 0 720 3 2008 523 2 1 2.5 103 3 3 0 0 12.1772 1 SLvl SLvl TA Y Detached CBlock Y Irregular
1020 242772 9025 6 6 1982 2176 1 2 400 11 2008 1054 2 0 2.0 221 26 4 0 1 12.3999 1 SLvl SLvl TA N . BrkTil N .
1021 182077 12057 4 4 1964 1501 1 0 480 11 2006 786 2 1 2.5 195 42 3 0 0 12.1122 0 1.5Fin 1.5Fin TA N Attached PConc Y Regular
1022 225257 10071 6 4 1961 1122 3 0 520 1 2008 1413 1 1 1.5 171 47 4 0 1 12.325 0 SLvl SLvl Gd N BuiltIn BrkTil N Regular
1023 191804 5368 8 5 1962 1308 3 2 0 4 2007 686 2 0 2.0 43 45 2 1 1 12.1642 1 SFoyer SFoyer Gd N . PConc Y .
1024 235180 6394 5 3 1996 2067 1 0 400 11 2010 589 3 1 3.5 184 14 1 0 0 12.3681 1 SLvl SLvl Gd Y . BrkTil Y Irregular
1025 203981 12763 3 5 1990 1888 1 1 480 4 2009 1502 2 0 2.0 105 19 2 0 0 12.2258 1 1Story 1Story Gd N . PConc Y Regular
1026 247871 12903 6 3 2008 2200 4 1 520 11 2006 595 3 0 3.0 50 -2 2 0 1 12.4207 1 2Story 2Story Gd N . CBlock N Regular
1027 234877 6252 6 9 1979 2371 5 1 280 5 2006 1624 1 1 1.5 198 27 2 0 1 12.3668 0 SFoyer SFoyer Ex Y Attached PConc N .
1028 239063 5058 8 6 1983 1336 4 1 576 5 2006 771 3 1 3.5 72 23 4 1 1 12.3845 1 SFoyer SFoyer Gd N NA PConc Y Irregular
1029 219660 6064 9 6 1971 803 4 2 576 2 2007 1192 2 0 2.0 184 36 4 1 1 12.2998 1 1Story 1Story Ex N BuiltIn PConc N Regular
1030 201451 14079 3 7 2003 2155 2 2 520 2 2008 1800 1 0 1.0 25 5 4 0 0 12.2133 1 2Story 2Story TA Y NA BrkTil Y .
1031 241205 9190 9 8 1968 1794 3 1 0 11 2009 1626 1 0 1.0 122 41 3 1 1 12.3934 1 SFoyer SFoyer TA N BuiltIn PConc N Regular
1032 165883 8999 4 3 1991 1131 2 1 280 9 2010 925 3 1 3.5 46 19 3 0 0 12.019 0 SFoyer SFoyer Gd N NA BrkTil N Irregular
1033 199693 9546 4 7 2006 841 3 0 640 11 2009 1284 2 0 2.0 257 3 2 0 0 12.2045 0 2Story 2Story Gd Y BuiltIn CBlock Y .
1034 218611 6198 6 6 1991 1713 5 1 640 8 2006 1139 1 0 1.0 127 15 1 0 1 12.295 0 SFoyer SFoyer Ex Y . BrkTil . Regular
1035 303280 7096 8 8 1956 2490 3 2 720 11 2006 674 3 0 3.0 223 50 1 1 1 12.6224 0 1.5Fin 1.5Fin Ex N Detached BrkTil Y Regular
1036 190410 13622 7 4 1962 1594 5 0 520 1 2006 957 3 0 3.0 210 44 3 1 1 12.1569 0 2Story 2Story Ex Y BuiltIn CBlock N .
1037 231414 11890 8 5 1991 1660 4 0 280 1 2008 1026 1 1 1.5 149 17 1 1 1 12.352 0 1.5Fin 1.5Fin Gd Y NA CBlock Y Regular
1038 262256 11832 9 8 2002 1197 1 2 480 3 2008 1452 1 1 1.5 201 6 1 1 1 12.4771 0 SLvl SLvl Ex Y Detached CBlock N .
1039 156647 8039 3 8 1995 923 5 2 400 8 2006 1305 2 1 2.5 16 11 3 0 0 11.9618 1 1Story 1Story Gd N Detached CBlock N Irregular
1040 141752 12085 4 3 1956 805 1 2 280 8 2009 1073 1 1 1.5 100 53 3 0 0 11.8618 1 1.5Fin 1.5Fin Ex N NA CBlock N Regular
1041 232093 6025 8 9 2007 1771 1 1 0 4 2009 1793 2 0 2.0 32 2 3 1 1 12.3549 1 1Story 1Story Gd N NA BrkTil Y .
1042 225843 12785 3 8 1966 2328 4 1 576 5 2010 1064 2 0 2.0 220 44 4 0 0 12.3276 0 1Story 1Story Gd Y Attached PConc N Regular
1043 244519 11417 9 9 1997 1421 2 0 400 7 2008 1743 1 1 1.5 33 11 1 1 1 12.407 1 SFoyer SFoyer TA N BuiltIn PConc Y Irregular
1044 199863 11829 6 6 2006 1015 5 2 280 4 2007 1042 3 0 3.0 275 1 1 0 1 12.2054 1 SFoyer SFoyer Gd N Detached BrkTil N Irregular
1045 200528 14474 5 4 1973 1320 3 0 520 7 2007 907 2 0 2.0 128 34 2 0 0 12.2087 0 1.5Fin 1.5Fin TA Y Detached BrkTil N Regular
1046 164691 6230 6 5 1952 1009 5 0 0 8 2008 1472 1 1 1.5 133 56 1 0 1 12.0118 0 1Story 1Story TA N Attached PConc N Irregular
1047 167730 11700 3 8 1973 1496 3 0 400 10 2006 590 1 1 1.5 159 33 1 0 0 12.0301 0 SLvl SLvl Ex N Detached BrkTil Y Regular
1048 206605 11845 6 3 1954 1635 3 2 280 10 2010 1309 3 0 3.0 182 56 4 0 1 12.2386 1 2Story 2Story Ex N NA BrkTil N Regular
1049 233883 14466 4 5 1975 2291 4 0 640 3 2007 917 1 1 1.5 7 32 1 0 0 12.3626 0 SFoyer SFoyer TA N Attached PConc Y .
1050 201748 9941 7 4 1989 1559 1 1 400 6 2007 798 2 1 2.5 27 18 4 1 1 12.2148 0 1Story 1Story TA Y NA BrkTil . Irregular
1051 258404 13485 9 4 2004 1254 4 1 640 2 2007 1758 1 1 1.5 76 3 2 1 1 12.4623 0 SLvl SLvl Ex Y Detached BrkTil Y .
1052 238995 7928 9 3 1970 1041 1 2 640 8 2009 1727 2 1 2.5 238 39 2 1 1 12.3842 1 SFoyer SFoyer TA N BuiltIn PConc . .
1053 258140 5666 9 8 1980 1619 2 0 280 12 2009 637 1 1 1.5 160 29 1 1 1 12.4613 0 2Story 2Story TA N Attached BrkTil . Regular
1054 225462 10749 9 7 1958 852 3 0 280 6 2007 1757 3 0 3.0 140 49 4 1 1 12.3259 0 2Story 2Story Gd N Detached PConc N Regular
1055 267736 10371 7 6 1966 2061 2 1 480 2 2007 1153 2 0 2.0 271 41 1 1 1 12.4978 1 1.5Fin 1.5Fin Gd Y NA CBlock N Regular
1056 278301 15082 7 8 1990 2554 1 1 640 9 2008 1260 2 1 2.5 129 18 3 1 1 12.5365 1 1Story 1Story TA Y NA BrkTil N Irregular
1057 146826 13001 3 4 1964 1105 5 2 520 1 2009 1761 3 1 3.5 11 45 1 0 0 11.897 0 SLvl SLvl TA N BuiltIn CBlock Y Irregular
1058 182242 8990 3 8 1983 1531 2 1 480 2 2010 1346 3 1 3.5 32 27 2 0 0 12.1131 1 SFoyer SFoyer Gd N Detached PConc N Regular
1059 234040 5006 3 3 1991 2481 1 2 576 1 2010 1717 3 1 3.5 207 19 2 0 0 12.3632 0 SLvl SLvl Ex Y NA PConc N Irregular
1060 183155 6044 3 5 1989 1928 1 2 480 8 2010 791 2 0 2.0 275 21 1 0 0 12.1181 1 SFoyer SFoyer Gd N . PConc N Regular
1061 242006 5860 8 5 1991 1726 5 2 400 7 2007 962 1 1 1.5 267 16 3 1 1 12.3967 1 1Story 1Story TA Y Attached PConc N Regular
1062 205556 15333 7 8 1950 1147 5 1 520 8 2007 983 3 0 3.0 271 57 1 1 1 12.2335 0 SFoyer SFoyer Gd Y BuiltIn BrkTil N .
1063 193256 6833 5 3 2000 1234 5 0 640 6 2010 1775 3 0 3.0 72 10 1 0 0 12.1718 0 1.5Fin 1.5Fin Ex Y Detached BrkTil Y Regular
1064 214861 8370 8 4 1990 887 1 0 280 1 2007 595 1 1 1.5 44 17 3 1 1 12.2777 1 1Story 1Story Ex Y NA PConc Y Irregular
1065 269498 9630 9 3 1998 2123 3 1 480 10 2009 1103 2 1 2.5 257 11 4 1 1 12.5043 1 2Story 2Story TA Y Attached CBlock N Regular
1066 158307 12144 3 3 1977 1862 5 0 280 5 2010 1210 2 0 2.0 27 33 1 0 0 11.9723 1 1Story 1Story Gd Y . CBlock N Irregular
1067 280385 8517 8 8 2000 2490 2 1 400 3 2010 1512 3 1 3.5 56 10 1 1 1 12.5439 1 2Story 2Story TA Y . BrkTil N Regular
1068 186800 13928 5 7 1972 994 2 1 640 11 2009 1308 3 0 3.0 119 37 4 0 0 12.1378 0 1.5Fin 1.5Fin TA Y BuiltIn CBlock N .
1069 235312 7065 7 5 1970 1868 4 2 400 12 2007 1422 3 1 3.5 121 37 2 1 1 12.3687 1 SFoyer SFoyer Gd Y NA BrkTil N Irregular
1070 225297 8201 4 6 1965 2281 2 0 576 5 2007 1734 3 1 3.5 152 42 4 0 0 12.3252 1 2Story 2Story Ex Y Attached BrkTil N Regular
1071 195348 5362 3 4 1967 1222 3 2 640 12 2009 1450 1 0 1.0 207 42 1 0 0 12.1825 0 SFoyer SFoyer Gd N Detached PConc N .
1072 267235 15315 8 4 1996 2136 3 1 480 8 2009 871 3 0 3.0 233 13 1 1 1 12.4959 1 1Story 1Story TA Y NA BrkTil N .
1073 188873 13506 5 5 1999 821 1 2 640 8 2008 1503 1 0 1.0 277 9 2 0 0 12.1488 1 SLvl SLvl TA Y Detached BrkTil N Irregular
1074 279158 9136 9 5 2003 1557 4 1 576 1 2007 1340 3 1 3.5 6 4 1 1 1 12.5395 1 SLvl SLvl Gd N Attached BrkTil N Regular
1075 184188 6128 5 9 1956 1259 2 1 520 11 2009 1320 3 0 3.0 287 53 2 0 0 12.1237 0 SFoyer SFoyer Gd N Detached CBlock N Irregular
1076 214695 9607 5 5 1998 1922 2 2 400 5 2008 1461 2 0 2.0 164 10 4 0 0 12.277 1 SFoyer SFoyer Gd Y Detached BrkTil . Regular
1077 182451 8436 5 3 1959 1420 3 1 640 10 2007 616 1 1 1.5 51 48 2 0 0 12.1142 0 SLvl SLvl Ex N BuiltIn CBlock Y Regular
1078 252747 12185 9 8 1959 1227 1 2 640 2 2010 1594 1 0 1.0 135 51 4 1 1 12.4401 0 1.5Fin 1.5Fin Ex N NA CBlock N Regular
1079 225421 10254 7 6 1953 1791 5 1 720 11 2007 795 3 1 3.5 151 54 4 1 1 12.3257 1 SFoyer SFoyer Gd N Detached BrkTil Y Irregular
1080 201458 8495 3 8 1961 2104 4 2 576 3 2008 558 1 0 1.0 173 47 1 0 0 12.2133 1 SFoyer SFoyer Gd N NA BrkTil N Regular
1081 219321 10819 7 9 1999 1231 4 1 520 6 2008 1391 2 1 2.5 257 9 3 1 1 12.2983 1 SLvl SLvl Ex N Attached PConc N Regular
1082 182726 9921 5 3 1962 1449 1 0 520 4 2006 761 3 0 3.0 243 44 1 0 0 12.1157 1 SFoyer SFoyer TA Y . BrkTil Y .
1083 275548 6648 8 8 1994 2211 1 1 280 3 2007 935 1 1 1.5 158 13 3 1 1 12.5265 1 1Story 1Story Ex N Detached PConc Y .
1084 172857 11342 5 7 1951 1682 5 2 0 3 2006 1519 3 0 3.0 243 55 4 0 0 12.0602 0 SFoyer SFoyer Ex N NA PConc Y Regular
1085 156388 5291 4 5 1990 831 5 0 640 8 2006 509 1 0 1.0 95 16 1 0 0 11.9601 1 1.5Fin 1.5Fin TA Y Attached BrkTil N .
1086 258328 10096 9 5 1955 1400 5 0 720 8 2006 1443 3 1 3.5 30 51 3 1 1 12.462 1 1Story 1Story TA N . CBlock Y .
1087 204341 14286 8 5 1960 1096 3 1 280 1 2009 1243 3 0 3.0 170 49 1 1 1 12.2275 0 SFoyer SFoyer TA N NA BrkTil . Regular
1088 224058 9309 6 5 2006 1304 4 0 640 10 2010 1293 3 1 3.5 21 4 3 0 1 12.3197 0 SFoyer SFoyer TA Y BuiltIn CBlock Y Regular
1089 311149 8834 9 5 2001 2452 5 0 720 11 2010 1210 3 0 3.0 202 9 4 1 1 12.648 0 SLvl SLvl Gd Y NA CBlock . Irregular
;
run;


/*First 5lines of our dataset-----------------------------------------------------------------*/
proc print data=HousePrice (obs=5);
run;

/*Total number of numeric variables-----------------------------------------------------------*/
proc means data=HousePrice; 
   var _NUMERIC_;          
run;

/*Total number of categorical variables-------------------------------------------------------*/
proc freq data=HousePrice; 
   tables _CHARACTER_;         
run;

/*DATA CLEANING/PREPARATION AND FEATURE ENGINEERING-------------------------------------------*/
/*We deal with numeric variables--------------------------------------------------------------*/
/*Check correlation between numeric variable with target variable-----------------------------*/
proc corr data=HousePrice ; 
var
SalePrice
Lot_Area
Overall_Qual
Overall_Cond
Year_Built
Gr_Liv_Area
Bedroom_AbvGr
Fireplaces
Garage_Area
Mo_Sold
Yr_Sold
Basement_Area
Full_Bathroom
Half_Bathroom
Total_Bathroom
Deck_Porch_Area
Age_Sold
Season_Sold
Overall_Qual2
Overall_Cond2
Log_Price
Bonus;
run;
/*=> Based on this table, we will select 11 num variable as having >50% coefficient-----------*/

/*Next, we deal with categorical variables----------------------------------------------------*/
/*Dummy coding for categorical variables - I select House_style2 for this part----------------*/;
/*Use proc freq to check the frequency*/
proc freq data=HousePrice;
table House_Style2;
run;
/*Create dummy coding for all categories of House_Style2*/
data HousePrice;
set HousePrice;
If House_Style2 = "1Story" then House_Style2_1 = 1; else House_Style2_1 = 0;
If House_Style2 = "1.5Fin" then House_Style2_2 = 2; else House_Style2_2 = 0;
If House_Style2 = "2Story" then House_Style2_3 = 3; else House_Style2_3 = 0;
If House_Style2 = "SFoyer" then House_Style2_4 = 4; else House_Style2_4 = 0;
If House_Style2 = "SLvl" then House_Style2_5 = 5; else House_Style2_5 = 0;
run;

/*Next is to deal with missing values---------------------------------------------------------*/
proc means data=HousePrice  n nmiss ; /*numeric var*/
run;
/*=> no missing value for all numeric variables*/

proc freq data=HousePrice; /*categorical var*/
table House_Style2 Heating_QC Central_Air Garage_Type_2 Foundation_2 Masonry_Veneer Lot_Shape_2
Bonus	score;
run;
/*=> for any missing or NA values for categorical variables, we replace them by mode. It does not 
make sense to replace them with median or mean for categorical variables*/
/*Replace NA and missing values by mode for the following variables*/
data HousePrice;
set HousePrice;
if Garage_Type_2="NA" then Garage_Type_2="Attached";
if Garage_Type_2="" then Garage_Type_2="Attached";
run;

proc freq data=HousePrice;/*check to see if NA and missing variables are replaced*/
table Garage_Type_2;
run;

data HousePrice;
set HousePrice;
if Masonry_Veneer="" then Masonry_Veneer="N";
run;

proc freq data=HousePrice;/*check to see if NA and missing variables are replaced*/
table Masonry_Veneer;
run;

data HousePrice;
set HousePrice;
if Lot_Shape_2="" then Lot_Shape_2="Regular";
run;

proc freq data=HousePrice;/*check to see if NA and missing variables are replaced*/
table Lot_Shape_2;
run;

/*Next we drop PID column as it is just ID number - not adding any info; we drop House_style
column as it is included in simpler manner in column House_Style2; we drop score as it does
not contain any values; we drop log_Price as we dont wish to release values of variables
that we are trying to predict*/

data HousePrice;
set HousePrice (drop = PID House_Style score Log_Price);
run;

/*Numeric variables - Removing outliers-----------------------------------------------------*/
title "Box plot of year built";
proc sgplot data = HousePrice;
vbox Year_Built;
run;

title "Box plot of living area";
proc sgplot data = HousePrice;
vbox Gr_Liv_Area;
run;

title "Box plot of grarage area";
proc sgplot data = HousePrice;
vbox Garage_Area;
run;

/*=> possible outliers*/
proc means data = HousePrice noprint;
   var Year_Built;
   output out=houseQ
          Q1=
          Q3=
          QRange= / autoname;
run;

data HousePrice;
   set HousePrice;
   if _n_ = 1 then set houseQ;
   if Year_Built le Year_Built_Q1 - 1.5*Year_Built_QRange and not missing(Year_Built) or
      Year_Built ge Year_Built_Q3 + 1.5*Year_Built_QRange then
      outlier = 'x';
run;

proc freq data=HousePrice;
table outlier;
run;

data HousePrice;
set HousePrice;
if outlier ne 'x';
run;

proc means data = HousePrice noprint;
   var Gr_Liv_Area;
   output out=houseQ
          Q1=
          Q3=
          QRange= / autoname;
run;

data HousePrice;
   set HousePrice;
   if _n_ = 1 then set houseQ;
   if Gr_Liv_Area le Gr_Liv_Area_Q1 - 1.5*Gr_Liv_Area_QRange and not missing(Gr_Liv_Area) or
     Gr_Liv_Area ge Gr_Liv_Area_Q3 + 1.5*Gr_Liv_Area_QRange then
      outlier = 'x';
run;

proc freq data=HousePrice;
table outlier;
run;

data HousePrice;
set HousePrice;
if outlier ne 'x';
run;

proc means data = HousePrice noprint;
   var Garage_Area;
   output out=houseQ
          Q1=
          Q3=
          QRange= / autoname;
run;

data HousePrice;
   set HousePrice;
   if _n_ = 1 then set houseQ;
   if Garage_Area le Garage_Area_Q1 - 1.5*Garage_Area_QRange and not missing(Garage_Area) or
     Garage_Area ge Garage_Area_Q3 + 1.5*Garage_Area_QRange then
      outlier = 'x';
run;

proc freq data=HousePrice;
table outlier;
run;

data HousePrice;
set HousePrice;
if outlier ne 'x';
run;

/*EXPLORATORY DATA-------------------------------------------------------------------------*/
proc sgplot data=HousePrice;
scatter x=Overall_Qual y=SalePrice; 	
ellipse x=Overall_Qual y=SalePrice; 	
reg x=Overall_Qual y=SalePrice/cli clm;
run;

proc sgplot data=HousePrice;
scatter x=Year_Built y=SalePrice; 	
ellipse x=Year_Built y=SalePrice; 	
reg x=Year_Built y=SalePrice/cli clm;
run;

proc sgplot data=HousePrice;
scatter x=Gr_Liv_Area y=SalePrice; 	
ellipse x=Gr_Liv_Area y=SalePrice; 	
reg x=Gr_Liv_Area y=SalePrice/cli clm;
run;

proc sgplot data=HousePrice;
scatter x=Garage_Area y=SalePrice; 	
ellipse x=Garage_Area y=SalePrice; 	
reg x=Garage_Area y=SalePrice/cli clm;
run;

proc sgplot data=HousePrice;
scatter x=Basement_Area y=SalePrice; 	
ellipse x=Basement_Area y=SalePrice; 	
reg x=Basement_Area y=SalePrice/cli clm;
run;

proc sgplot data=HousePrice;
scatter x=Full_Bathroom y=SalePrice; 	
ellipse x=Full_Bathroom y=SalePrice; 	
reg x=Full_Bathroom y=SalePrice/cli clm;
run;

proc sgplot data=HousePrice;
scatter x=Total_Bathroom y=SalePrice; 	
ellipse x=Total_Bathroom y=SalePrice; 	
reg x=Total_Bathroom y=SalePrice/cli clm;
run;

proc sgplot data=HousePrice;
scatter x=Age_Sold y=SalePrice; 	
ellipse x=Age_Sold y=SalePrice; 	
reg x=Age_Sold y=SalePrice/cli clm;
run;

/*DATA SPLIT-------------------------------------------------------------------------------*/
data temp; 
set HousePrice; 
n=ranuni(100); 
run; 
  
proc sort data=temp; by n;
run;

data training testing; 
set temp nobs=nobs; 
if _n_<=.8*nobs then output training; 
else output testing; 
run;
