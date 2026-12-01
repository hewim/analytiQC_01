
# =-=-=-=-=-=-=-=-=-=-=-=-=-=-=--=-=-=-=-=-=-=--=-=-=-=-=-=-=--=-=-=-=-=-=-=
# 00200_calc.R
# Projekt: WPF | Beyond Westgard
# E-mail: helge.wimmer@hcw.ac.at
# Erstellungsdatum: 2026-11-24
# letzte Änderung:  2026-01-24
today <- format(Sys.Date(), format = "%d.%m.%Y") # heutiges Datum
# Version: 1.0
# =-=-=-=-=-=-=-=-=-=-=-=-=-=-=--=-=-=-=-=-=-=--=-=-=-=-=-=-=--=-=-=-=-=-=-=

anqc_mw <- mean(dataset$value)
anqc_sd <- sd(dataset$value)
anqc_cv <- anqc_sd/anqc_mw*100
anqc_bias <- (anqc_mw-zielwert)/zielwert*100