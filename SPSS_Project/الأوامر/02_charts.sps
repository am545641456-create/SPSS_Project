* ============================================================
* PART 2 : Charts  ->  charts.pdf
* IMPORTANT: change the GET FILE path below first.
* ============================================================

GET FILE='C:\Program Files\IBM\SPSS\Statistics\27\Samples\English\Employee data.sav'.

* 1) Pie chart: distribution of Employment Category (jobcat).
GRAPH /PIE=COUNT BY jobcat.

* 2) Bar chart: mean Current Salary for each Gender.
GRAPH /BAR(SIMPLE)=MEAN(salary) BY gender.

* 3) Histogram of Current Salary with a normal curve.
GRAPH /HISTOGRAM(NORMAL)=salary.
