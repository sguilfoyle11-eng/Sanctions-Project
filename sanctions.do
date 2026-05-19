/*    ********************************************************    */
/*     Sanctions, Regime Type, and Income Inequality Analysis     */
/*    ********************************************************    */
/*               Author:      Sarah Guilfoyle                     */
/*               Date:        September 19, 2024                  */
/*               File:        sanctions.do                        */
/*               Purpose:     Sanctions Calculations              */
/*               Input File:  10-25-24 Finished Master            */
/*    ********************************************************    */

margins sanction gini_dispmean
marginsplot sanction gini_dispmean


sort ccode year
sum ccode year if ccode==ccode[_n-1]& year==year[_n-1] & ccode~=.
tab ccode  if ccode==ccode[_n-1]& year==year[_n-1] & ccode~=.

mi tsset ccode year

reg ginidispmean sanction e_polity2

reg gini_dispmean sanction e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti


reg gini_mktmean sanction e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti

reg rel_redmean sanction e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti

reg abs_redmean sanction e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti




/* mi estimate*/
mi import
mi tsset ccode year
mi xtset ccode year

mi estimate: regress gini_disp sanction GDPpercapitaconstant2015US Populationdensitypeoplepers
mi estimate: regress gini_disp sanction GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti
mi estimate: regress gini_mkt sanction e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti
mi estimate: regress abs_red sanction GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti /*significant*/
mi estimate: regress rel_red sanction GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti /*significant*/



mi estimate: regress abs_red sanction e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti

mi estimate: regress abs_redmean c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti

regress abs_redmean c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti

margins, dydx(sanction2) at(e_polity2=(-10(2)10))

marginsplot

margins, at(sanction2=(-10 0 10) e_polity2=(-10(2)10))

marginsplot

xtreg abs_redmean c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

xtregar abs_redmean c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

sort ccode year
xtreg abs_redmean c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti l.abs_redmean, re

/*abs_red*/

mi estimate: xtreg abs_red c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

mimrgns, dydx(sanction2) at(e_polity2=(-10(2)10)) cmdmargins
marginsplot

mi estimate, cmdok: xtregar abs_red c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

mimrgns, dydx(sanction2) at(e_polity2=(-10(2)10)) cmdmargins
marginsplot /*used*/


/*gini_disp*/

mi estimate: xtreg gini_disp c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

mi estimate: xtreg gini_disp l.gini_disp c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

mimrgns, dydx(sanction2) at(e_polity2=(-10(2)10)) cmdmargins
marginsplot

mi estimate, cmdok: xtregar gini_disp c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

mi estimate, cmdok: xtregar gini_disp sanction2 e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

mimrgns, dydx(sanction2) at(e_polity2=(-10(2)10)) cmdmargins
marginsplot
 
/*gini_mkt*/
 
mi estimate: xtreg gini_mkt c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

mimrgns, dydx(sanction2) at(e_polity2=(-10(2)10)) cmdmargins
marginsplot

mi estimate, cmdok: xtregar gini_mkt c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

mimrgns, dydx(sanction2) at(e_polity2=(-10(2)10)) cmdmargins
marginsplot

/*rel_red*/

mi estimate: xtreg rel_red c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

mimrgns, dydx(sanction2) at(e_polity2=(-10(2)10)) cmdmargins
marginsplot

mi estimate, cmdok: xtregar rel_red c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti, re

mimrgns, dydx(sanction2) at(e_polity2=(-10(2)10)) cmdmargins
marginsplot



/* Combining Graphs*/
graph combine (gini_dispmargin gini_mktmargin abs_redmargin rel_redmargin)
	cols(2) rows(2) imargin(medium)
	iscale(*1)
	title("Average Marginal Effects of Sanctions on 4 Measures of the estimated Gini Index with 95% CIs", size(medium)) ///
	saving(sanctionsmarginnarrative, replace)
	

/* ALS Lagging or A(r)DL I don't know where I got ALS*/
prais y x1 x2 , corc
predict double e , res
reg e L.e , noconst

ardl depvar indepvars


/*Difference in Differences with Propensity Score Matching*/

generate sanctionbi=0
replace sanctionbi=0
replace sanctionbi=1 if sanction2>0
replace sanctionbi=. if sanction2==.

mi estimate, cmdok: teffects psmatch (gini_disp) (c.sanction2##c.e_polity2) 

/* Democratic*/
teffects psmatch (gini_dispmean) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto) if e_polity2 > 5

outreg2 using myreg, word append ctitle(Gini Index of Household Disposable Income) replace

teffects psmatch (gini_mktmean) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto) if e_polity2 > 5

outreg2 using myreg, word append ctitle(Gini Index of Household Market Income)

/* Autocratic*/

teffects psmatch (gini_dispmean) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers) if e_polity2 < 6

/*mi estimate*/
/*Democratic*/
mi estimate, cmdok: teffects psmatch (gini_disp) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto) if e_polity2 > 5

mi estimate, cmdok: teffects psmatch (gini_mkt) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto) if e_polity2 > 5

/*Nondemocratic*/
mi estimate, cmdok: teffects psmatch (gini_disp) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto) if e_polity2 < 6

mi estimate, cmdok: teffects psmatch (gini_mkt) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto) if e_polity2 < 6

/*Anocracy*/

mi estimate, cmdok: teffects psmatch (gini_disp) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto) if e_polity2 < 6 & e_polity2 > -6

mi estimate, cmdok: teffects psmatch (gini_mkt) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto) if e_polity2 < 6 & e_polity2 >-6

/*Autocratic*/
mi estimate, cmdok: teffects psmatch (gini_disp) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto) if e_polity2 < -5

mi estimate, cmdok: teffects psmatch (gini_mkt) (sanctionbi GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto) if e_polity2 < -5


 
/* Democratic*/
teffects psmatch (gini_dispmean) (sanctionbi GDP popdensity FDIin) if e_polity2 > 5 /*p=0.000, b=-1.855*/

teffects psmatch (gini_dispmean) (tradesancbi GDP popdensity FDIin) if e_polity2 > 5 /*p=0.000, b=-3.333*/

teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin) if e_polity2 > 5 /*p=0.000, b=1.700*/


/* Non Democratic*/
teffects psmatch (gini_dispmean) (sanctionbi GDP popdensity FDIin) if e_polity2 < 6 /*Not significant with FDI*/

teffects psmatch (gini_dispmean) (tradesancbi GDP popdensity FDIin) if e_polity2 < 6 /*p=0.000, b=-3.1795*/

teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin) if e_polity2 < 6 /*p=0.003, b=-1.112*/

/*Anocracy*/
teffects psmatch (gini_dispmean) (sanctionbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6 /*p=0.000, b=-1.865*/

teffects psmatch (gini_dispmean) (tradesancbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6 /*p=0.003, b=-2.280*/

teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6 

/*Autocratic*/
teffects psmatch (gini_dispmean) (sanctionbi GDP popdensity FDIin) if e_polity2 < -5 /*Not significant with FDI*/

teffects psmatch (gini_dispmean) (tradesancbi GDP popdensity FDIin) if e_polity2 < -5 /*p=0.000, b=-3.030*/

teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin) if e_polity2 < -5 /*p=0.037, b=1.0999*/

 
 
 
 
 
 
c.sanction2##c.e_polity2 GDPpercapitaconstant2015US Populationdensitypeoplepers Foreigndirectinvestmentneto Foreigndirectinvestmentneti













/*Identify total years and countries*/
drop if missing(sanction2) 
drop if missing(e_polity2) 
drop if missing(GDPpercapitaconstant2015US) 
drop if missing(Populationdensitypeoplepers) 
drop if missing(Foreigndirectinvestmentneti) 
drop if missing(Foreigndirectinvestmentneto)
drop if missing(_1_gini_disp) 

codebook ccode year
