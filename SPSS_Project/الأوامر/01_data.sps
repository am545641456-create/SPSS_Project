* ============================================================
* PART 1 : Descriptive Statistics  ->  data.pdf
* IMPORTANT: change the GET FILE path below to the location of
*            Employee data.sav on this computer.
*            (Windows Search -> "Employee data.sav" -> Copy as path)
* ============================================================

GET FILE='C:\Program Files\IBM\SPSS\Statistics\27\Samples\English\Employee data.sav'.

* 1) Numeric variables: Mean, Median, Mode, Std. Deviation,
*    Variance, Range and the quartiles (25th, 50th, 75th).
FREQUENCIES VARIABLES=salary salbegin educ
  /FORMAT=NOTABLE
  /STATISTICS=MEAN MEDIAN MODE STDDEV VARIANCE RANGE
  /PERCENTILES=25 50 75
  /ORDER=ANALYSIS.

* 2) Frequency tables for the categorical variables.
FREQUENCIES VARIABLES=gender jobcat
  /ORDER=ANALYSIS.

* 3) Compact Descriptives table (Mean / SD / Variance / Min / Max / Range).
DESCRIPTIVES VARIABLES=salary salbegin educ
  /STATISTICS=MEAN STDDEV VARIANCE MIN MAX RANGE.
