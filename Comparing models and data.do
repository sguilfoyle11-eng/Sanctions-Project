/*    ********************************************************    */
/*     Sanctions, Regime Type, and Income Inequality Analysis     */
/*    ********************************************************    */
/*               Author:      Sarah Guilfoyle                     */
/*               Date:        February 10, 26                     */
/*               File:        sanctionsfinal.do                   */
/*               Purpose:     Sanctions Calculations              */
/*               Input File:  7-2-25 Master with import.dta       */
/*    ********************************************************    */

tsset ccode year

/*Model 1: xtregar, re; Model 2: Newey West Standard Errors*/
/*Table 1: Total Sanction Count*/
/*Without Interaction*/
xtregar gini_dispmean sanctionbi e_polity2 GDP popdensity FDIin, re
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year sanctionbi e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

xtregar gini_dispmean tsanctionbi e_polity2 GDP popdensity FDIin, re
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year tsanctionbi e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*With Interaction*/
xtregar gini_dispmean c.sanctionbi##c.e_polity2 GDP popdensity FDIin, re
outreg2 using myreg, word append ctitle(Model 3) 

newey gini_dispmean i.ccode i.year c.sanctionbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 4)

xtregar gini_dispmean c.tsanctionbi##c.e_polity2 GDP popdensity FDIin, re
outreg2 using myreg, word append ctitle(Model 3) 

newey gini_dispmean i.ccode i.year c.tsanctionbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 4)

/*Table 2: Sanction Types without interaction*/
/*Trade Sanctions*/
xtregar gini_dispmean trade e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year trade e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*Financial Sanctions*/
xtregar gini_dispmean financial e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1)

newey gini_dispmean i.ccode i.year financial e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*Import Sanctions*/
xtregar gini_dispmean import e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1)

newey gini_dispmean i.ccode i.year import e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)


/*Table 3: Sanction Types with interaction*/
/*Trade Sanctions*/
xtregar gini_dispmean c.tradesancbi##c.e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.tradesancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2) replace

xtregar gini_dispmean c.ttradesancbi##c.e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.ttradesancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*Financial Sanctions*/
xtregar gini_dispmean c.finsancbi##c.e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.finsancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

xtregar gini_dispmean c.tfinsancbi##c.e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.tfinsancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*Import Sanctions*/
xtregar gini_dispmean c.impsancbi##c.e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.impsancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

xtregar gini_dispmean c.timpsancbi##c.e_polity2 GDP popdensity FDIin, re 
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.timpsancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
outreg2 using myreg, word append ctitle(Model 2)

/*Margin Graphs*/
/*Graph 1: Total Sanctions with and without Interaction*/
xtregar gini_dispmean sanction2 e_polity2 l.gini_dispmean GDP popdensity FDIin, re
margins, dydx(sanction2) at(e_polity2=(-10(2)10)) post
marginsplot

newey gini_dispmean i.ccode i.year sanction2 e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(sanction2) at(e_polity2=(-10(2)10)) post
marginsplot

graph combine (tsarnoi tsnwnoi) cols(2) rows(1) imargin(medium) iscale(*1) title("Without Interaction", size(medium)) ///
	saving(totnoigph, replace)
	
xtregar gini_dispmean c.sanctionbi##c.e_polity2 GDP popdensity FDIin, re
margins, dydx(sanctionbi) at(e_polity2=(-10(2)10)) post
marginsplot

newey gini_dispmean i.ccode i.year c.sanctionbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(sanctionbi) at(e_polity2=(-10(2)10)) post
marginsplot

xtregar gini_dispmean c.tsanctionbi##c.e_polity2 GDP popdensity FDIin, re
margins, dydx(tsanctionbi) at(e_polity2=(-10(2)10)) post
marginsplot

newey gini_dispmean i.ccode i.year c.tsanctionbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(tsanctionbi) at(e_polity2=(-10(2)10)) post
marginsplot

graph combine (tsar tsnw)
	cols(2) rows(1) imargin(medium)
	iscale(*1)
	title("Average Marginal Effects of All Sanctions on the estimated Gini Index with a 95% CI", size(medium)) ///
	saving(totgph, replace)
	
graph combine (totnoi tot) cols(1) rows(2) imargin(medium) iscale(*1) title("Without Interaction", size(medium)) ///
	saving(totnoigph, replace)


	
/*Figure 2: Types With Interaction*/
/*Trade Sanctions*/
xtregar gini_dispmean c.tradesancbi##c.e_polity2 GDP popdensity FDIin, re 
margins, dydx(tradesancbi) at(e_polity2=(-10(2)10)) post
marginsplot 

newey gini_dispmean i.ccode i.year c.tradesancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(tradesancbi) at(e_polity2=(-10(2)10)) post
marginsplot

xtregar gini_dispmean c.ttradesancbi##c.e_polity2 GDP popdensity FDIin, re 
margins, dydx(ttradesancbi) at(e_polity2=(-10(2)10)) post
marginsplot 

newey gini_dispmean i.ccode i.year c.ttradesancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(ttradesancbi) at(e_polity2=(-10(2)10)) post
marginsplot
	
graph combine (trar trnw)
	cols(2) rows(1) imargin(medium)
	iscale(*1)
	title("Average Marginal Effects of Trade Sanctions on the Estimated Gini Index with a 95% CI", size(medium)) ///
	saving(tradegph, replace)

/*Financial Sanctions*/
xtregar gini_dispmean c.finsancbi##c.e_polity2 GDP popdensity FDIin, re 
margins, dydx(finsancbi) at(e_polity2=(-10(2)10)) post
marginsplot

newey gini_dispmean i.ccode i.year c.finsancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(finsancbi) at(e_polity2=(-10(2)10)) post
marginsplot

xtregar gini_dispmean c.tfinsancbi##c.e_polity2 GDP popdensity FDIin, re 
margins, dydx(tfinsancbi) at(e_polity2=(-10(2)10)) post
marginsplot

newey gini_dispmean i.ccode i.year c.tfinsancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(tfinsancbi) at(e_polity2=(-10(2)10)) post
marginsplot

graph combine (fiar finw) title("Average Marginal Effects of Financial Sanctions on the Estimated Gini Index with a 95% CI", size(medium)) ///
	saving(financialgph, replace)

/*Import Sanctions*/
xtregar gini_dispmean c.impsancbi##c.e_polity2 GDP popdensity FDIin, re 
margins, dydx(impsancbi) at(e_polity2=(-10(2)10)) post
marginsplot 

newey gini_dispmean i.ccode i.year c.impsancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(impsancbi) at(e_polity2=(-10(2)10)) post
marginsplot
  
xtregar gini_dispmean c.timpsancbi##c.e_polity2 GDP popdensity FDIin, re 
margins, dydx(timpsancbi) at(e_polity2=(-10(2)10)) post
marginsplot 

newey gini_dispmean i.ccode i.year c.timpsancbi##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(timpsancbi) at(e_polity2=(-10(2)10)) post
marginsplot
	
graph combine (imar imnw) ///
	cols(2) rows(1) imargin(medium) ///
	iscale(*1) ///
	title("Average Marginal Effects of Trade Sanctions on the Estimated Gini Index with a 95% CI", size(medium)) ///
	saving(importgph, replace)

graph combine (trade financial import) cols(1) rows(3) imargin(medium) iscale(*1) 
	saving(importgph, replace)

/*Model 3: Difference in Differences*/
/*Table 9: Total Sanctions*/
teffects psmatch (gini_dispmean) (sanctionbi GDP popdensity FDIin) if e_polity2 > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (gini_dispmean) (sanctionbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (gini_dispmean) (sanctionbi GDP popdensity FDIin) if e_polity2 < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 10: Trade Sanctions*/
teffects psmatch (gini_dispmean) (tradesancbi GDP popdensity FDIin) if e_polity2 > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (gini_dispmean) (tradesancbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (gini_dispmean) (tradesancbi GDP popdensity FDIin) if e_polity2 < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 11: Financial Sanctions*/
teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin) if e_polity2 > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin) if e_polity2 < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 12: Import Sanctions*/
teffects psmatch (gini_dispmean) (impsancbi GDP popdensity FDIin) if e_polity2 > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (gini_dispmean) (impsancbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (gini_dispmean) (impsancbi GDP popdensity FDIin) if e_polity2 < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 9: All regime types*/
teffects psmatch (gini_dispmean) (sanctionbi GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Total) replace

teffects psmatch (gini_dispmean) (tradesancbi GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Trade) 

teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Financial)

teffects psmatch (gini_dispmean) (impsancbi GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Import)

/*With polity*/
teffects psmatch (gini_dispmean) (sanctionbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Total) replace

teffects psmatch (gini_dispmean) (tradesancbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Trade) 

teffects psmatch (gini_dispmean) (finsancbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Financial)

teffects psmatch (gini_dispmean) (impsancbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Import)

/*Extra Margin Tables*/
/*Table 5: Margins Total Sanction Count*/
xtregar gini_dispmean c.sanction2##c.e_polity2 l.gini_dispmean GDP popdensity FDIin, re
margins, dydx(sanction2) at(e_polity2=(-10(2)10)) post
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.sanction2##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(sanction2) at(e_polity2=(-10(2)10)) post
outreg2 using myreg, word append ctitle(Model 2)

/*Table 6: Margins Trade Sanctions*/
xtregar gini_dispmean c.trade##c.e_polity2 l.gini_dispmean GDP popdensity FDIin, re 
margins, dydx(trade) at(e_polity2=(-10(2)10)) post
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.trade##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(trade) at(e_polity2=(-10(2)10)) post
outreg2 using myreg, word append ctitle(Model 2)

/*Table 7: Margins Financial Sanctions*/
xtregar gini_dispmean c.financial##c.e_polity2 l.gini_dispmean GDP popdensity FDIin, re 
margins, dydx(financial) at(e_polity2=(-10(2)10)) post
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.financial##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(financial) at(e_polity2=(-10(2)10)) post
outreg2 using myreg, word append ctitle(Model 2)

/*Table 8: Margins Import Sanctions*/
xtregar gini_dispmean c.import##c.e_polity2 l.gini_dispmean GDP popdensity FDIin, re 
margins, dydx(import) at(e_polity2=(-10(2)10)) post
outreg2 using myreg, word append ctitle(Model 1) replace

newey gini_dispmean i.ccode i.year c.import##c.e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(import) at(e_polity2=(-10(2)10)) post
outreg2 using myreg, word append ctitle(Model 2)

/*Removed Figure 2: Types Without Interaction*/
/*Trade Sanctions*/
xtregar gini_dispmean trade e_polity2 l.gini_dispmean GDP popdensity FDIin, re 
margins, dydx(trade) at(e_polity2=(-10(2)10)) post
marginsplot 

newey gini_dispmean i.ccode i.year trade e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(trade) at(e_polity2=(-10(2)10)) post
marginsplot
  
	
graph combine (trarnoi trnwnoi)
	cols(2) rows(1) imargin(medium)
	iscale(*1)
	title("Average Marginal Effects of Trade Sanctions on the Estimated Gini Index with a 95% CI", size(medium)) ///
	saving(tradenoi, replace)

/*Financial Sanctions*/
xtregar gini_dispmean financial e_polity2 l.gini_dispmean GDP popdensity FDIin, re 
margins, dydx(financial) at(e_polity2=(-10(2)10)) post
marginsplot

newey gini_dispmean i.ccode i.year financial e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(financial) at(e_polity2=(-10(2)10)) post
marginsplot

graph combine (fiarnoi finwnoi) title("Financial Sanctions", size(medium)) ///
	saving(financialnoi, replace)

/*Import Sanctions*/
xtregar gini_dispmean import e_polity2 l.gini_dispmean GDP popdensity FDIin, re 
margins, dydx(import) at(e_polity2=(-10(2)10)) post
marginsplot 

newey gini_dispmean i.ccode i.year import e_polity2 GDP popdensity FDIin, lag(1) force
margins, dydx(import) at(e_polity2=(-10(2)10)) post
marginsplot
  
	
graph combine (imarnoi imnwnoi) ///
	cols(2) rows(1) imargin(medium) ///
	iscale(*1) ///
	title("Import Sanctions", size(medium)) ///
	saving(importnoi, replace)

graph combine (tradenoi financialnoi importnoi) cols(1) rows(3) imargin(medium) iscale(*1) 
	saving(typenoigph, replace)





/*Poster Graph*/
graph combine (tot trade financial import)
	cols(2) rows(2) imargin(medium)
	iscale(*1)
	title("Average Marginal Effects of Trade Sanctions on the Estimated Gini Index with a 95% CI", size(medium)) ///
	saving(poster, replace)