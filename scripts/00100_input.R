
# ==================================================
# 
# Projekt: DataValidR
# Script: 00100_input.R
#
# Zweck:
# Import von csv-Dateien in R und Speicherung als data.frame
#
# Input:
# directory: Verzeichnis der csv-Datei
# datafile: Name der csv-Datei ohne Endung .csv
#
# Output:
# data.frame 'dataset'
#
# Autor: H. Wimmer
# Erstellt: 13.11.2026
# =================================================

# librarys
library(tidyverse)

# Workspace bereinigen!
rm(list = ls(all.names = TRUE))

# geöffnete Grafen schließen
graphics.off()

# Lösche Konsole
cat("\014") 

# Funktiopnen einlesen
source("R/read_measurements.R")
source("R/LJP_ggplot.R")

# heutiges Datum
today <- format(Sys.Date(), format = "%d.%m.%Y")

# Autor für Ausdrucke
author <- "BioAB28V"

# Dateiname
datafile <- "data_3"

# Verzeichis
directory <- "data/raw"

# Einheit der x-Variable
xEinheit <- "mg/L"

# Chargennummer der KOntrolle
kontr_chnr <- "LT143 HN"

# Bezeichnungder Kontrolle
kontr_bez <- "Kontrolle normal"

# Zielwert der Kontrollwerte
zielwert <- 110

# Standardabweichung der Kontrollwerte
sd_abw <- 1.84

# die Funktion  read_sv_auto() liest eine CSV-Datei ein und übergibt die Daten 
# der Variable dataset

dataset <- read_measurements(paste0(directory, "/", datafile, ".csv"))


# Aufruf der Funktion LJP_ggplot() aus dem Script 00310_LJP_ggplot.R
plot_aqc <- LJP_ggplot(
  values = dataset$value,
  target = zielwert,
  sd = sd_abw,
  title = "Levey-Jennings-Diagramm",
  yAchse = "Messwert"
)


saveRDS(
  plot_aqc,
  "data/processed/plot_aqc.rds"
)


# Erstelle Report
quarto::quarto_render(input = "reports/Aufgabe_A.qmd", 
                   output_format = "revealjs",
                   execute_params = list(
                     dataset = dataset,
                     today = today,
                     author = author,
                     xEinheit = xEinheit,
                     target = zielwert,
                     sd = sd_abw,
                     kontr_chnr = kontr_chnr,
                     kontr_bez = kontr_bez,
                     datafile = paste0(datafile, ".csv")
                   ))


# Fertig
message("Done. See data/processed and outputs/ for results.")



