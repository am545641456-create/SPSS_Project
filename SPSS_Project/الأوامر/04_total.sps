* ============================================================
* PART 4 : Compute Variable  ->  total.pdf
* IMPORTANT: change the GET FILE path below first.
* ============================================================

GET FILE='C:\Program Files\IBM\SPSS\Statistics\27\Samples\English\Employee data.sav'.

* Make sure no split is active.
SPLIT FILE OFF.

COMPUTE total = salary + salbegin.
VARIABLE LABELS total 'Current Salary + Beginning Salary'.
EXECUTE.

FREQUENCIES VARIABLES=total
  /FORMAT=NOTABLE
  /STATISTICS=MEAN MEDIAN MODE STDDEV VARIANCE RANGE
  /PERCENTILES=25 50 75
  /ORDER=ANALYSIS.

DESCRIPTIVES VARIABLES=total
  /STATISTICS=MEAN STDDEV VARIANCE MIN MAX RANGE.

* Histogram of the new variable with a normal curve.
GRAPH /HISTOGRAM(NORMAL)=total.
