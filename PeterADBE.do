
* ANALISIS FINANCIERO CON STATA: ADOBE (ADBE)
ssc install getsymbols, replace

getsymbols ADBE, fd(3) fm(1) fy(2006) ld(29) lm(05) ly(2026)

describe

bcal create spdiario, from(daten) generate(date) excludemissing(daten) replace

tsset date

rename open_ADBE open
rename high_ADBE high
rename low_ADBE low
rename close_ADBE close
rename adjclose_ADBE price
rename volume_ADBE volume

generate logprice = ln(price)
generate return = d.logprice

generate crisisapple = 0
replace crisisapple = 1 if daten == td(21sep2010)
capture drop period

label variable daten "calendar date"
label variable date "business date"
label variable open "open price"
label variable high "high price"
label variable low "low price"
label variable close "close price"
label variable volume "trade volume"
label variable price "adj price"
label variable logprice "logarithmic price"
label variable return "logarithmic return"

tsline price

list date if daten == td(15sep2008)
list date if daten == td(16mar2020)
list date if daten == td(21sep2010)
list date if daten == td(15sep2022)
list date if daten == td(12mar2026)

tsline return,tline(680 1188 3574 4205 5060, lp(dash) lc(red)) ttext(-0.12 680 "Crisis 2008", place(c) size(small)) ttext(-0.20 1188 "Crisis Apple/Flash", place(c) size(small)) ttext(-0.17 3574 "COVID-19", place(c) size(small)) ttext(-0.19 4205 "Figma", place(c) size(small)) ttext(-0.15 5060 "Salida CEO", place(c) size(small)) xlab(, angle(45) labs(small))
	
summarize return, detail

swilk return

summarize return if daten != td(21sep2010), detail

histogram return, normal kdensity kdenopts(lcolor(red))

qnorm return, grid
pnorm return, grid

dfuller logprice
tsline logprice

dfuller return, lags(2) regress
tsline return

pac return
