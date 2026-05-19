/*    ********************************************************    */
/*     Sanctions, Regime Type, and Income Inequality Analysis     */
/*    ********************************************************    */
/*               Author:      Sarah Guilfoyle                     */
/*               Date:        June 20, 2025                       */
/*               File:        tiessanctionsfinal.do               */
/*               Purpose:     Sanctions Calculations              */
/*               Input File:  Ties.dta       */
/*    ********************************************************    */

tsset ccode year

/*Model 1: xtregar, re; Model 2: Newey West Standard Errors*/
/*Table 1: Total Sanction Count*/
/*Without Interaction*/
xtregar gini_dispmean sancharm e_polity2 GDP popdensity FDIin, re
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year sancharm e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*With Interaction*/
xtregar gini_dispmean c.sancharm##c.e_polity2 GDP popdensity FDIin, re
outreg2 using myreg, word append ctitle(Model 3) 

newey gini_dispmean i.ccode i.year c.sancharm##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 4)

/*Table 2: Sanction Types without interaction*/
/*Trade Sanctions*/
xtregar gini_dispmean ttradeharm e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year ttradeharm e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*Financial Sanctions*/
xtregar gini_dispmean tfinharm e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1)

newey gini_dispmean i.ccode i.year tfinharm e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*Import Sanctions*/
xtregar gini_dispmean timpharm e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1)

newey gini_dispmean i.ccode i.year timpharm e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)


/*Table 3: Sanction Types with interaction*/
/*Trade Sanctions*/
xtregar gini_dispmean c.ttradeharm##c.e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.ttradeharm##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*Financial Sanctions*/
xtregar gini_dispmean c.tfinharm##c.e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1)

newey gini_dispmean i.ccode i.year c.tfinharm##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*Import Sanctions*/
xtregar gini_dispmean c.timpharm##c.e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1)

newey gini_dispmean i.ccode i.year c.timpharm##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*Margin Graphs*/
/*Graph 1: Total Sanctions with and without Interaction*/
xtregar gini_dispmean sancharm e_polity2 l.gini_dispmean GDP popdensity FDIin, re
margins, dydx(sancharm) at(e_polity2=(-10(2)10)) post
marginsplot

newey gini_dispmean i.ccode i.year sancharm e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(sancharm) at(e_polity2=(-10(2)10)) post
marginsplot

graph combine (tsarnoi tsnwnoi) cols(2) rows(1) imargin(medium) iscale(*1) title("Without Interaction", size(medium)) ///
	saving(totnoigph, replace)
	
xtregar gini_dispmean c.sancharm##c.e_polity2 l.gini_dispmean GDP popdensity FDIin, re
margins, dydx(sancharm) at(e_polity2=(-10(2)10)) post
marginsplot

newey gini_dispmean i.ccode i.year c.sancharm##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(sancharm) at(e_polity2=(-10(2)10)) post
marginsplot

graph combine (tsar tsnw)
	cols(2) rows(1) imargin(medium)
	iscale(*1)
	title("Average Marginal Effects of All Sanctions on the estimated Gini Index with a 95% CI", size(medium)) ///
	saving(totgph, replace)
	
graph combine (ttotnoi ttot) cols(1) rows(2) imargin(medium) iscale(*1) title("Without Interaction", size(medium)) ///
	saving(ttotnoigph, replace)


	
/*Figure 2: Types With Interaction*/
/*Trade Sanctions*/
xtregar gini_dispmean c.ttradeharm##c.e_polity2 l.gini_dispmean GDP popdensity FDIin, re 
margins, dydx(ttradeharm) at(e_polity2=(-10(2)10)) post
marginsplot 

newey gini_dispmean i.ccode i.year c.ttradeharm##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(ttradeharm) at(e_polity2=(-10(2)10)) post
marginsplot
  
	
graph combine (ttrar ttrnw)
	cols(2) rows(1) imargin(medium)
	iscale(*1)
	title("Average Marginal Effects of Trade Sanctions on the Estimated Gini Index with a 95% CI", size(medium)) ///
	saving(ttradegph, replace)

/*Financial Sanctions*/
xtregar gini_dispmean c.tfinharm##c.e_polity2 l.gini_dispmean GDP popdensity FDIin, re 
margins, dydx(tfinharm) at(e_polity2=(-10(2)10)) post
marginsplot

newey gini_dispmean i.ccode i.year c.tfinharm##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(tfinharm) at(e_polity2=(-10(2)10)) post
marginsplot

graph combine (tfiar tfinw) title("Average Marginal Effects of Financial Sanctions on the Estimated Gini Index with a 95% CI", size(medium)) ///
	saving(tfinancialgph, replace)

/*Import Sanctions*/
xtregar gini_dispmean c.timpharm##c.e_polity2 l.gini_dispmean GDP popdensity FDIin, re 
margins, dydx(timpharm) at(e_polity2=(-10(2)10)) post
marginsplot 

newey gini_dispmean i.ccode i.year c.timpharm##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(timpharm) at(e_polity2=(-10(2)10)) post
marginsplot
  
	
graph combine (timar timnw) ///
	cols(2) rows(1) imargin(medium) ///
	iscale(*1) ///
	title("Average Marginal Effects of Trade Sanctions on the Estimated Gini Index with a 95% CI", size(medium)) ///

graph combine (ttrade tfinancial timport) cols(1) rows(3) imargin(medium) iscale(*1) 

/*Model 3: Difference in Differences*/
/*Table 9: Total Sanctions*/
teffects psmatch (gini_dispmean) (tsanctionbi GDP popdensity FDIin) if e_polity2 > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (gini_dispmean) (tsanctionbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (gini_dispmean) (tsanctionbi GDP popdensity FDIin) if e_polity2 < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 10: Trade Sanctions*/
teffects psmatch (gini_dispmean) (ttradesancbi GDP popdensity FDIin) if e_polity2 > 5
outreg2 using myreg, word append ctitle(Democracy)

teffects psmatch (gini_dispmean) (ttradesancbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (gini_dispmean) (ttradesancbi GDP popdensity FDIin) if e_polity2 < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 11: Financial Sanctions*/
teffects psmatch (gini_dispmean) (tfinsancbi GDP popdensity FDIin) if e_polity2 > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (gini_dispmean) (tfinsancbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (gini_dispmean) (tfinsancbi GDP popdensity FDIin) if e_polity2 < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 12: Import Sanctions*/
teffects psmatch (gini_dispmean) (timpsancbi GDP popdensity FDIin) if e_polity2 > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (gini_dispmean) (timpsancbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (gini_dispmean) (timpsancbi GDP popdensity FDIin) if e_polity2 < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 9: All regime types*/
teffects psmatch (gini_dispmean) (tsanctionbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Total) replace

teffects psmatch (gini_dispmean) (ttradesancbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Trade) 

teffects psmatch (gini_dispmean) (tfinsancbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Financial)

teffects psmatch (gini_dispmean) (timpsancbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Import)