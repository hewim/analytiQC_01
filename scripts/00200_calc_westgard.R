
# =-=-=-=-=-=-=-=-=-=-=-=-=-=-=--=-=-=-=-=-=-=--=-=-=-=-=-=-=--=-=-=-=-=-=-=
# 00200_calc_westgard.R
# Projekt: WPF | Beyond Westgard
# E-mail: helge.wimmer@hcw.ac.at
# Erstellungsdatum: 2026-11-24
# letzte Änderung:  2026-01-24
today <- format(Sys.Date(), format = "%d.%m.%Y") # heutiges Datum
# Version: 1.0
# =-=-=-=-=-=-=-=-=-=-=-=-=-=-=--=-=-=-=-=-=-=--=-=-=-=-=-=-=--=-=-=-=-=-=-=


# WEstgard Regeln implementieren

# 1_2s: Ein Wert liegt außerhalb von ±2 SD
rule_1_2s <- function(x, mean, sd) {
  which(abs((x - mean) / sd) > 2)
}

# 1_3s: Ein Wert liegt außerhalb von ±3 SD
rule_1_3s <- function(x, mean, sd) {
  which(abs((x - mean) / sd) > 3)
}

# 2_2s: Zwei aufeinanderfolgende Werte liegen außerhalb von ±2 SD auf derselben Seite des Mittelwerts
rule_2_2s <- function(x, mean, sd) {
  
  z <- (x - mean) / sd
  
  which(
    abs(z[-1]) > 2 &
      abs(z[-length(z)]) > 2 &
      sign(z[-1]) == sign(z[-length(z)])
  ) + 1
}

# R_4s: Ein Wert liegt außerhalb von ±2 SD und der nächste Wert liegt auf der anderen Seite des Mittelwerts außerhalb von ±2 SD
rule_R_4s <- function(x, mean, sd) {
  
  z <- (x - mean) / sd
  
  which(abs(diff(z)) > 4) + 1
}

# 4_1s: Vier aufeinanderfolgende Werte liegen außerhalb von ±1 SD auf derselben Seite des Mittelwerts
rule_4_1s <- function(x, mean, sd) {
  
  z <- (x - mean) / sd
  
  which(
    sapply(4:length(z), function(i) {
      w <- z[(i - 3):i]
      all(w > 1) || all(w < -1)
    })
  ) + 3
}

# 10x: Zehn aufeinanderfolgende Werte liegen auf derselben Seite des Mittelwerts
rule_10x <- function(x, mean, sd) {
  
  z <- (x - mean) / sd
  
  if (length(z) < 10) {
    return(integer(0))
  }
  
  which(
    sapply(10:length(z), function(i) {
      w <- z[(i - 9):i]
      all(w > 0) || all(w < 0)
    })
  ) + 9
}



qc_report <- function(x, mean, sd) {
  
  rules <- list(
    "1_2s" = rule_1_2s(x, mean, sd),
    "1_3s" = rule_1_3s(x, mean, sd),
    "2_2s" = rule_2_2s(x, mean, sd),
    "R_4s" = rule_R_4s(x, mean, sd),
    "4_1s" = rule_4_1s(x, mean, sd),
    "10x"  = rule_10x(x, mean, sd)
  )
  
  data.frame(
    rule = names(rules),
    violated = lengths(rules) > 0,
    n = lengths(rules),
    positions = vapply(
      rules,
      function(x) paste(x, collapse = ", "),
      character(1)
    ),
    row.names = NULL
  )
}



qc_report(
  dataset$value,
  mean = zielwert,
  sd = sd_abw
)
