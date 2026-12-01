* ============================================================
* PART 3 : Split File  ->  split.pdf
* IMPORTANT: change the GET FILE path below first.
* ============================================================

GET FILE='C:\Program Files\IBM\SPSS\Statistics\27\Samples\English\Employee data.sav'.

* Sort the cases by the grouping variable (required before SPLIT FILE).
SORT CASES BY gender.

* Split the output into two groups: Female and Male.
SPLIT FILE LAYERED BY gender.

FREQUENCIES VARIABLES=salary salbegin
  /FORMAT=NOTABLE
  /STATISTICS=MEAN MEDIAN STDDEV VARIANCE RANGE
  /PERCENTILES=25 50 75
  /ORDER=ANALYSIS.

DESCRIPTIVES VARIABLES=salary salbegin
  /STATISTICS=MEAN STDDEV VARIANCE MIN MAX RANGE.

* Turn the split off so it does not affect later analyses.
SPLIT FILE OFF.
