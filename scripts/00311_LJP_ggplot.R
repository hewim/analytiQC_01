library(tidyverse)

plot_lj <- function(
    values,
    target,
    sd,
    title = "Levey-Jennings-Diagramm",
    yAchse = "Messwert"
) {
  
  n <- length(x)
  
  df <- data.frame(
    run = seq_len(n),
    value = x,
    rule = "none"
  )
  
  # Warnregel
  df$rule[rule_1_2s(x, mean, sd)] <- "warning"
  
  # Ablehnungsregeln
  critical <- unique(c(
    rule_1_3s(x, mean, sd),
    rule_2_2s(x, mean, sd),
    rule_R_4s(x, mean, sd),
    rule_4_1s(x, mean, sd),
    rule_10x(x, mean, sd)
  ))
  
  df$rule[critical] <- "critical"
  
  ggplot(df, aes(run, value)) +
    
    geom_line(colour = "grey50") +
    
    geom_point(
      aes(colour = rule),
      size = 3
    ) +
    
    scale_colour_manual(
      values = c(
        none = "black",
        warning = "orange",
        critical = "red"
      ),
      labels = c(
        none = "keine Verletzung",
        warning = "1_2s",
        critical = "Westgard-Regel"
      ),
      name = NULL
    ) +
    
    geom_hline(yintercept = mean) +
    
    geom_hline(
      yintercept = c(mean - sd, mean + sd),
      linetype = "dashed"
    ) +
    
    geom_hline(
      yintercept = c(mean - 2 * sd, mean + 2 * sd),
      colour = "orange"
    ) +
    
    geom_hline(
      yintercept = c(mean - 3 * sd, mean + 3 * sd),
      colour = "red"
    ) +
    
    labs(
      title = "Levey-Jennings-Diagramm",
      x = "Messnummer",
      y = "Kontrollwert"
    ) +
    
    theme_bw()
}