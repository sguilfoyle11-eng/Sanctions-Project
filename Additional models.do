
generate regimetype=.
replace regimetype=-1 if polity<-5
replace regimetype=0 if polity>-6 & polity<6
replace regimetype=1 if polity>=6 & polity<=10
generate regimetype=.
replace regimetype=-1 if e_polity2<-5
replace regimetype=0 if e_polity2>-6 & e_polity2<6
replace regimetype=1 if e_polity2>=6 & e_polity2<=10

/*Model 1: Regression with lagged Dependent*/
/*GSDB*/
reg gini_dispmean l.gini_dispmean c.sanction2##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(sanction2) at(regimetype=(-1(1)1)) post
marginsplot 
reg gini_dispmean l.gini_dispmean c.trade##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(trade) at(regimetype=(-1(1)1)) post
marginsplot
reg  gini_dispmean l.gini_dispmean c.financial##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(financial) at(regimetype=(-1(1)1)) post
marginsplot
reg gini_dispmean l.gini_dispmean c.import##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(import) at(regimetype=(-1(1)1)) post
marginsplot
    /*Bivariate*/
reg gini_dispmean l.gini_dispmean c.sanctionbi##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(sanctionbi) at(regimetype=(-1(1)1)) post
marginsplot 
reg gini_dispmean l.gini_dispmean c.tradesancbi##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(tradesancbi) at(regimetype=(-1(1)1)) post
marginsplot
reg  gini_dispmean l.gini_dispmean c.finsancbi##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(finsancbi) at(regimetype=(-1(1)1)) post
marginsplot
reg gini_dispmean l.gini_dispmean c.impsancbi##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(impsancbi) at(regimetype=(-1(1)1)) post
marginsplot
/*TIES*/
reg gini_dispmean l.gini_dispmean c.sancharm##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(sancharm) at(regimetype=(-1(1)1)) post
marginsplot
reg gini_dispmean l.gini_dispmean c.ttradeharm##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(ttradeharm) at(regimetype=(-1(1)1)) post
marginsplot
reg gini_dispmean l.gini_dispmean c.timpharm##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(timpharm) at(regimetype=(-1(1)1)) post
marginsplot
reg gini_dispmean l.gini_dispmean c.tfinharm##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(tfinharm) at(regimetype=(-1(1)1)) post
marginsplot
reg gini_dispmean l.gini_dispmean c.taidharm##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(taidharm) at(regimetype=(-1(1)1)) post
marginsplot
    /*Bivariate*/
reg gini_dispmean l.gini_dispmean c.tsanctionbi##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(tsanctionbi) at(regimetype=(-1(1)1)) post
marginsplot
reg gini_dispmean l.gini_dispmean c.ttradesancbi##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(ttradesancbi) at(regimetype=(-1(1)1)) post
marginsplot
reg gini_dispmean l.gini_dispmean c.timpsancbi##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(timpsancbi) at(regimetype=(-1(1)1)) post
marginsplot
reg gini_dispmean l.gini_dispmean c.tfinsancbi##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(tfinsancbi) at(regimetype=(-1(1)1)) post
marginsplot
reg gini_dispmean l.gini_dispmean c.taidsancbi##c.regimetype GDP popdensity FDIin, cluster(ccode)
margins, dydx(taidsancbi) at(regimetype=(-1(1)1)) post
marginsplot
/*Replication Needs Work*/
reg f_net c.sanction##c.polity l.f_net labor aidcom_dep trade_dep fdi 
margins, dydx(sanction) at(polity=(-10(2)10)) post
marginsplot
reg f_net c.t_sanc##c.polity l.f_net labor aidcom_dep trade_dep fdi 
margins, dydx(t_sanc) at(polity=(-10(2)10)) post
marginsplot
reg f_net c.import##c.polity l.f_net labor aidcom_dep trade_dep fdi 
margins, dydx(import) at(polity=(-10(2)10)) post
marginsplot
reg f_net c.aid##c.polity l.f_net labor aidcom_dep trade_dep fdi 
margins, dydx(aid) at(polity=(-10(2)10)) post
marginsplot
reg f_net c.im_tcost##c.polity l.f_net labor aidcom_dep trade_dep fdi 
margins, dydx(im_tcost) at(polity=(-10(2)10)) post
marginsplot
reg f_net c.aid_tcost##c.polity l.f_net labor aidcom_dep trade_dep fdi 
margins, dydx(aid_tcost) at(polity=(-10(2)10)) post
marginsplot

reg f_net c.sanction##c.regimetype l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode) 
margins, dydx(sanction) at(regimetype=(-1(1)1)) post
marginsplot
reg f_net c.t_sanc##c.regimetype l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode)  
margins, dydx(t_sanc) at(regimetype=(-1(1)1)) post
marginsplot
reg f_net c.import##c.regimetype l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode)  
margins, dydx(import) at(regimetype=(-1(1)1)) post
marginsplot
reg f_net c.aid##c.regimetype l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode)  
margins, dydx(aid) at(regimetype=(-1(1)1)) post
marginsplot
reg f_net c.im_tcost##c.regimetype l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode)  
margins, dydx(im_tcost) at(regimetype=(-1(1)1)) post
marginsplot
reg f_net c.aid_tcost##c.regimetype l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode)  
margins, dydx(aid_tcost) at(regimetype=(-1(1)1)) post
marginsplot

/*Model 2 GLS with AR(1)*/
/*GSDB*/
xtregar gini_dispmean c.sanction2##c.regimetype GDP popdensity FDIin, re
margins, dydx(sanction2) at(regimetype=(-1(1)1)) post
marginsplot
xtregar gini_dispmean c.trade##c.regimetype GDP popdensity FDIin, re 
margins, dydx(trade) at(regimetype=(-1(1)1)) post
marginsplot 
xtregar gini_dispmean c.financial##c.regimetype GDP popdensity FDIin, re 
margins, dydx(financial) at(regimetype=(-1(1)1)) post
marginsplot
xtregar gini_dispmean c.import##c.regimetype GDP popdensity FDIin, re 
margins, dydx(import) at(regimetype=(-1(1)1)) post
marginsplot 
    /*Bivariate*/
xtregar gini_dispmean c.sanctionbi##c.regimetype GDP popdensity FDIin, re
margins, dydx(sanctionbi) at(regimetype=(-1(1)1)) post
marginsplot
xtregar gini_dispmean c.tradesancbi##c.regimetype GDP popdensity FDIin, re 
margins, dydx(tradesancbi) at(regimetype=(-1(1)1)) post
marginsplot 
xtregar gini_dispmean c.finsancbi##c.regimetype GDP popdensity FDIin, re 
margins, dydx(finsancbi) at(regimetype=(-1(1)1)) post
marginsplot
xtregar gini_dispmean c.impsancbi##c.regimetype GDP popdensity FDIin, re 
margins, dydx(impsancbi) at(regimetype=(-1(1)1)) post
marginsplot 
/*TIES*/
xtregar gini_dispmean c.sancharm##c.regimetype GDP popdensity FDIin, re
margins, dydx(sancharm) at(regimetype=(-1(1)1)) post
marginsplot
xtregar gini_dispmean c.ttradeharm##c.regimetype GDP popdensity FDIin, re 
margins, dydx(ttradeharm) at(regimetype=(-1(1)1)) post
marginsplot 
xtregar gini_dispmean c.tfinharm##c.regimetype GDP popdensity FDIin, re 
margins, dydx(tfinharm) at(regimetype=(-1(1)1)) post
marginsplot
xtregar gini_dispmean c.timpharm##c.regimetype GDP popdensity FDIin, re 
margins, dydx(timpharm) at(regimetype=(-1(1)1)) post
marginsplot 
xtregar gini_dispmean c.taidharm##c.regimetype GDP popdensity FDIin, re 
margins, dydx(taidharm) at(regimetype=(-1(1)1)) post
marginsplot 
    /*Bivariate*/
xtregar gini_dispmean c.tsanctionbi##c.regimetype GDP popdensity FDIin, re
margins, dydx(tsanctionbi) at(regimetype=(-1(1)1)) post
marginsplot
xtregar gini_dispmean c.ttradesancbi##c.regimetype GDP popdensity FDIin, re 
margins, dydx(ttradesancbi) at(regimetype=(-1(1)1)) post
marginsplot 
xtregar gini_dispmean c.tfinsancbi##c.regimetype GDP popdensity FDIin, re 
margins, dydx(tfinsancbi) at(regimetype=(-1(1)1)) post
marginsplot
xtregar gini_dispmean c.timpsancbi##c.regimetype GDP popdensity FDIin, re 
margins, dydx(timpsancbi) at(regimetype=(-1(1)1)) post
marginsplot 
xtregar gini_dispmean c.taidsancbi##c.regimetype GDP popdensity FDIin, re 
margins, dydx(taidsancbi) at(regimetype=(-1(1)1)) post
marginsplot 
/*Replication/Jeong*/
xtregar f_net c.sanction##c.polity labor aidcom_dep trade_dep fdi, re 
margins, dydx(sanction) at(polity=(-10(2)10)) post
marginsplot
xtregar f_net c.t_sanc##c.polity labor aidcom_dep trade_dep fdi, re 
margins, dydx(t_sanc) at(polity=(-10(2)10)) post
marginsplot
xtregar f_net c.import##c.polity labor aidcom_dep trade_dep fdi, re 
margins, dydx(import) at(polity=(-10(2)10)) post
marginsplot
xtregar f_net c.aid##c.polity labor aidcom_dep trade_dep fdi, re 
margins, dydx(aid) at(polity=(-10(2)10)) post
marginsplot
xtregar f_net c.im_tcost##c.polity labor aidcom_dep trade_dep fdi, re 
margins, dydx(im_tcost) at(polity=(-10(2)10)) post
marginsplot
xtregar f_net c.aid_tcost##c.polity labor aidcom_dep trade_dep fdi, re 
margins, dydx(aid_tcost) at(polity=(-10(2)10)) post
marginsplot

xtregar f_net c.sanction##c.regimetype labor aidcom_dep trade_dep fdi, re 
margins, dydx(sanction) at(regimetype=(-1(1)1)) post
xtregar f_net c.t_sanc##c.regimetype labor aidcom_dep trade_dep fdi, re 
margins, dydx(t_sanc) at(regimetype=(-1(1)1)) post
xtregar f_net c.import##c.regimetype labor aidcom_dep trade_dep fdi, re 
margins, dydx(import) at(regimetype=(-1(1)1)) post
xtregar f_net c.aid##c.regimetype labor aidcom_dep trade_dep fdi, re 
margins, dydx(aid) at(regimetype=(-1(1)1)) post
xtregar f_net c.im_tcost##c.regimetype labor aidcom_dep trade_dep fdi, re 
margins, dydx(im_tcost) at(regimetype=(-1(1)1)) post
xtregar f_net c.aid_tcost##c.regimetype labor aidcom_dep trade_dep fdi, re 
margins, dydx(aid_tcost) at(regimetype=(-1(1)1)) post

/*Model 3: OLS with Newey West*/
/*GSDB*/
newey gini_dispmean i.ccode i.year c.sanction2##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(sanction2) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.trade##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(trade) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.financial##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(financial) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.import##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(import) at(regimetype=(-1(1)1)) post
marginsplot
   /*Bivariate*/
newey gini_dispmean i.ccode i.year c.sanctionbi##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(sanctionbi) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.tradesancbi##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(tradesancbi) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.finsancbi##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(finsancbi) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.impsancbi##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(impsancbi) at(regimetype=(-1(1)1)) post
marginsplot
/*TIES*/
newey gini_dispmean i.ccode i.year c.sancharm##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(sancharm) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.ttradeharm##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(ttradeharm) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.tfinharm##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(tfinharm) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.timpharm##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(timpharm) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.taidharm##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(taidharm) at(regimetype=(-1(1)1)) post
marginsplot
   /*Bivariate*/
newey gini_dispmean i.ccode i.year c.tsanctionbi##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(tsanctionbi) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.ttradesancbi##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(ttradesancbi) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.tfinsancbi##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(tfinsancbi) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.timpsancbi##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(timpsancbi) at(regimetype=(-1(1)1)) post
marginsplot
newey gini_dispmean i.ccode i.year c.taidsancbi##c.regimetype GDP popdensity FDIin, lag(1) force
margins, dydx(taidsancbi) at(regimetype=(-1(1)1)) post
marginsplot

/*Replication*/
newey f_net cd* yr* c.im_tcost##c.polity labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(im_tcost) at(polity=(-10(2)10)) post
marginsplot
newey f_net cd* yr* c.aid_tcost##c.polity labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(aid_tcost) at(polity=(-10(2)10)) post
marginsplot
newey f_net cd* yr* c.sanction##c.polity labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(sanction) at(polity=(-10(2)10)) post
marginsplot
newey f_net cd* yr* c.t_sanc##c.polity labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(t_sanc) at(polity=(-10(2)10)) post
marginsplot
newey f_net cd* yr* c.import##c.polity labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(import) at(polity=(-10(2)10)) post
marginsplot
newey f_net cd* yr* c.aid##c.polity labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(aid) at(polity=(-10(2)10)) post
marginsplot

newey f_net cd* yr* c.im_tcost##c.regimetype labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(im_tcost) at(regimetype=(-1(1)1)) post
newey f_net cd* yr* c.aid_tcost##c.regimetype labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(aid_tcost) at(regimetype=(-1(1)1)) post
newey f_net cd* yr* c.sanction##c.regimetype labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(sanction) at(regimetype=(-1(1)1)) post
newey f_net cd* yr* c.t_sanc##c.regimetype labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(t_sanc) at(regimetype=(-1(1)1)) post
newey f_net cd* yr* c.import##c.regimetype labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(import) at(regimetype=(-1(1)1)) post
newey f_net cd* yr* c.aid##c.regimetype labor aidcom_dep trade_dep fdi,force lag(1) 
margins, dydx(aid) at(regimetype=(-1(1)1)) post

/*Model 4: Two way fixed effects with year and country*/
ssc install reghdfe
/*Separate Fixed Effects*/
reghdfe gini_dispmean c.sanction2##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(sanction2) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.trade##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(trade) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.financial##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(financial) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.import##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(import) at(regimetype=(-1(1)1)) post
marginsplot 
   /*Bivariate*/
reghdfe gini_dispmean c.sanctionbi##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(sanctionbi) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.tradesancbi##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(tradesancbi) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.finsancbi##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(finsancbi) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.impsancbi##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(impsancbi) at(regimetype=(-1(1)1)) post
marginsplot 
/*TIES*/
reghdfe gini_dispmean c.sancharm##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(sancharm) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.ttradeharm##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(ttradeharm) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.tfinharm##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(tfinharm) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.timpharm##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(timpharm) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.taidharm##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(taidharm) at(regimetype=(-1(1)1)) post
marginsplot 
   /*Bivariate*/
reghdfe gini_dispmean c.tsanctionbi##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(tsanctionbi) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.ttradesancbi##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(ttradesancbi) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.tfinsancbi##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(tfinsancbi) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.timpsancbi##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(timpsancbi) at(regimetype=(-1(1)1)) post
marginsplot 
reghdfe gini_dispmean c.taidsancbi##c.regimetype GDP popdensity FDIin, absorb(country year)
margins, dydx(taidsancbi) at(regimetype=(-1(1)1)) post
marginsplot 
/*Replication*/
reghdfe f_net c.sanction##c.polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(sanction) at(polity=(-10(2)10)) post
marginsplot 
reghdfe f_net c.t_sanc##c.polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(t_sanc) at(polity=(-10(2)10)) post
marginsplot 
reghdfe f_net c.import##c.polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(import) at(polity=(-10(2)10)) post
marginsplot 
reghdfe f_net c.aid##c.polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(aid) at(polity=(-10(2)10)) post
marginsplot 
reghdfe f_net c.im_tcost##c.polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(im_tcost) at(polity=(-10(2)10)) post
marginsplot 
reghdfe f_net c.aid_tcost##c.polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(aid_tcost) at(polity=(-10(2)10)) post
marginsplot 

reghdfe f_net c.sanction##c.regimetype labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(sanction) at(regimetype=(-1(1)1)) post
reghdfe f_net c.t_sanc##c.regimetype labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(t_sanc) at(regimetype=(-1(1)1)) post
reghdfe f_net c.import##c.regimetype labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(import) at(regimetype=(-1(1)1)) post
reghdfe f_net c.aid##c.regimetype labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(aid) at(regimetype=(-1(1)1)) post
reghdfe f_net c.im_tcost##c.regimetype labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(im_tcost) at(regimetype=(-1(1)1)) post
reghdfe f_net c.aid_tcost##c.regimetype labor aidcom_dep trade_dep fdi, absorb(ccode year)
margins, dydx(aid_tcost) at(regimetype=(-1(1)1)) post



/*Model 5: Difference in Differences*/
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
teffects psmatch (gini_dispmean) (sanctionbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Total) replace

teffects psmatch (gini_dispmean) (tradesancbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Trade) 

teffects psmatch (gini_dispmean) (finsancbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Financial)

teffects psmatch (gini_dispmean) (impsancbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Import)

/*TIES*/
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

/*AID*/
teffects psmatch (gini_dispmean) (taidsancbi GDP popdensity FDIin) if e_polity2 > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (gini_dispmean) (taidsancbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (gini_dispmean) (taidsancbi GDP popdensity FDIin) if e_polity2 < -5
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

teffects psmatch (gini_dispmean) (taidsancbi e_polity2 GDP popdensity FDIin)
outreg2 using myreg, word append ctitle(Aid)

/*Replication*/
/*Table 9: Total Sanctions*/
teffects psmatch (f_net) (sanction lag_gdppc ln_pop fdi) if polity > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (f_net) (sanction lag_gdppc ln_pop fdi) if polity < 6 & polity >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (f_net) (sanction lag_gdppc ln_pop fdi) if polity < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 10: Trade Sanctions*/
teffects psmatch (f_net) (t_sanc lag_gdppc ln_pop fdi) if polity > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (f_net) (t_sanc lag_gdppc ln_pop fdi) if polity < 6 & polity >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (f_net) (t_sanc lag_gdppc ln_pop fdi) if polity < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 11: Financial Sanctions N/A
teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin) if e_polity2 > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin) if e_polity2 < 6 & e_polity2 >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin) if e_polity2 < -5
outreg2 using myreg, word append ctitle(Autocracy)*/

/*Table 12: Import Sanctions*/
teffects psmatch (f_net) (import lag_gdppc ln_pop fdi) if polity > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (f_net) (import lag_gdppc ln_pop fdi) if polity < 6 & polity >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (f_net) (import lag_gdppc ln_pop fdi) if polity < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Aid sanctions*/
/*Table 12: Import Sanctions*/
teffects psmatch (f_net) (aid lag_gdppc ln_pop fdi) if polity > 5
outreg2 using myreg, word append ctitle(Democracy) replace

teffects psmatch (f_net) (aid lag_gdppc ln_pop fdi) if polity < 6 & polity >-6
outreg2 using myreg, word append ctitle(Anocracy) 

teffects psmatch (f_net) (aid lag_gdppc ln_pop fdi) if polity < -5
outreg2 using myreg, word append ctitle(Autocracy)

/*Table 9: All regime types*/
teffects psmatch (f_net) (sanction lag_gdppc ln_pop fdi polity)
outreg2 using myreg, word append ctitle(Total) replace

teffects psmatch (f_net) (t_sanc lag_gdppc ln_pop fdi polity)
outreg2 using myreg, word append ctitle(Trade) 

/*teffects psmatch (gini_dispmean) (finsancbi GDP popdensity FDIin polity)
outreg2 using myreg, word append ctitle(Financial) */

teffects psmatch (f_net) (import lag_gdppc ln_pop fdi polity)
outreg2 using myreg, word append ctitle(Import)

teffects psmatch (f_net) (aid lag_gdppc ln_pop fdi polity)
outreg2 using myreg, word append ctitle(aid)

/*Model 1: Regression with lagged Dependent*/
/*GSDB*/
reg gini_dispmean l.gini_dispmean sanction2 e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean trade e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean financial e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean import e_polity2 GDP popdensity FDIin, cluster(ccode)

    /*Bivariate*/
reg gini_dispmean l.gini_dispmean sanctionbi e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean tradesancbi e_polity2 GDP popdensity FDIin, cluster(ccode)
reg  gini_dispmean l.gini_dispmean finsancbi e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean impsancbi e_polity2 GDP popdensity FDIin, cluster(ccode)

/*TIES*/
reg gini_dispmean l.gini_dispmean sancharm e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean ttradeharm e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean timpharm e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean tfinharm e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean taidharm e_polity2 GDP popdensity FDIin, cluster(ccode)

    /*Bivariate*/
reg gini_dispmean l.gini_dispmean tsanctionbi e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean ttradesancbi e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean timpsancbi e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean tfinsancbi e_polity2 GDP popdensity FDIin, cluster(ccode)
reg gini_dispmean l.gini_dispmean taidsancbi e_polity2 GDP popdensity FDIin, cluster(ccode)

/*Replication Needs Work*/
reg f_net sanction polity l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode)
reg f_net t_sanc polity l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode) 
reg f_net import polity l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode)
reg f_net aid polity l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode)
reg f_net im_tcost polity l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode)
reg f_net aid_tcost polity l.f_net labor aidcom_dep trade_dep fdi, cluster(ccode)


/*Model 2 GLS with AR(1)*/
/*GSDB*/
xtregar gini_dispmean sanction2 e_polity2 GDP popdensity FDIin, re
xtregar gini_dispmean trade e_polity2 GDP popdensity FDIin, re 
xtregar gini_dispmean financial e_polity2 GDP popdensity FDIin, re 
xtregar gini_dispmean import e_polity2 GDP popdensity FDIin, re 

    /*Bivariate*/
xtregar gini_dispmean sanctionbi e_polity2 GDP popdensity FDIin, re
xtregar gini_dispmean tradesancbi e_polity2 GDP popdensity FDIin, re 
xtregar gini_dispmean finsancbi e_polity2 GDP popdensity FDIin, re 
xtregar gini_dispmean impsancbi e_polity2 GDP popdensity FDIin, re 

/*TIES*/
xtregar gini_dispmean sancharm e_polity2 GDP popdensity FDIin, re
xtregar gini_dispmean ttradeharm e_polity2 GDP popdensity FDIin, re 
xtregar gini_dispmean tfinharm e_polity2 GDP popdensity FDIin, re 
xtregar gini_dispmean timpharm e_polity2 GDP popdensity FDIin, re 
xtregar gini_dispmean taidharm e_polity2 GDP popdensity FDIin, re 

    /*Bivariate*/
xtregar gini_dispmean tsanctionbi e_polity2 GDP popdensity FDIin, re
xtregar gini_dispmean ttradesancbi e_polity2 GDP popdensity FDIin, re 
xtregar gini_dispmean tfinsancbi e_polity2 GDP popdensity FDIin, re 
xtregar gini_dispmean timpsancbi e_polity2 GDP popdensity FDIin, re 
xtregar gini_dispmean taidsancbi e_polity2 GDP popdensity FDIin, re 

/*Replication/Jeong*/
xtregar f_net sanction polity labor aidcom_dep trade_dep fdi, re 
xtregar f_net t_sanc polity labor aidcom_dep trade_dep fdi, re 
xtregar f_net import polity labor aidcom_dep trade_dep fdi, re 
xtregar f_net aid polity labor aidcom_dep trade_dep fdi, re 
xtregar f_net im_tcost polity labor aidcom_dep trade_dep fdi, re 
xtregar f_net aid_tcost polity labor aidcom_dep trade_dep fdi, re 


/*Model 3: OLS with Newey West*/
/*GSDB*/
newey gini_dispmean i.ccode i.year sanction2 e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year trade e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year financial e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year import e_polity2 GDP popdensity FDIin, lag(1) force
   /*Bivariate*/
newey gini_dispmean i.ccode i.year sanctionbi e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year tradesancbi e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year finsancbi e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year impsancbi e_polity2 GDP popdensity FDIin, lag(1) force

/*TIES*/
newey gini_dispmean i.ccode i.year sancharm e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year ttradeharm e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year tfinharm e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year timpharm e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year taidharm e_polity2 GDP popdensity FDIin, lag(1) force

   /*Bivariate*/
newey gini_dispmean i.ccode i.year tsanctionbi e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year ttradesancbi e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year tfinsancbi e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year timpsancbi e_polity2 GDP popdensity FDIin, lag(1) force
newey gini_dispmean i.ccode i.year taidsancbi e_polity2 GDP popdensity FDIin, lag(1) force

/*Replication*/
newey f_net cd* yr* im_tcost polity labor aidcom_dep trade_dep fdi,force lag(1) 
newey f_net cd* yr* aid_tcost polity labor aidcom_dep trade_dep fdi,force lag(1) 
newey f_net cd* yr* sanction polity labor aidcom_dep trade_dep fdi,force lag(1) 
newey f_net cd* yr* t_sanc polity labor aidcom_dep trade_dep fdi,force lag(1) 
newey f_net cd* yr* import polity labor aidcom_dep trade_dep fdi,force lag(1) 
newey f_net cd* yr* aid polity labor aidcom_dep trade_dep fdi,force lag(1) 


/*Model 4: Two way fixed effects with year and country*/
ssc install reghdfe
reghdfe gini_dispmean sanction2 e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean trade e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean financial e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean import e_polity2 GDP popdensity FDIin, absorb(country year)

   /*Bivariate*/
reghdfe gini_dispmean sanctionbi e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean tradesancbi e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean finsancbi e_polity2 GDP popdensity FDIin, absorb(country year) 
reghdfe gini_dispmean impsancbi e_polity2 GDP popdensity FDIin, absorb(country year)
 
/*TIES*/
reghdfe gini_dispmean sancharm e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean ttradeharm e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean tfinharm e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean timpharm e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean taidharm e_polity2 GDP popdensity FDIin, absorb(country year)

   /*Bivariate*/
reghdfe gini_dispmean tsanctionbi e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean ttradesancbi e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean tfinsancbi e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean timpsancbi e_polity2 GDP popdensity FDIin, absorb(country year)
reghdfe gini_dispmean taidsancbi e_polity2 GDP popdensity FDIin, absorb(country year)

/*Replication*/
reghdfe f_net sanction polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
reghdfe f_net t_sanc polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
reghdfe f_net import polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
reghdfe f_net aid polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
reghdfe f_net im_tcost polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
reghdfe f_net aid_tcost polity labor aidcom_dep trade_dep fdi, absorb(ccode year)
