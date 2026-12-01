read_measurements <- function(path) {
  
  # Check if the file exists
  stopifnot(file.exists(path))
  
  
  # 
  data <- read_delim(
    path,
    delim = ";",
    locale = locale(date_names = "de", 
                    decimal_mark = ","),
    escape_double = FALSE,
    trim_ws = TRUE
  )
  

  
  if (any(vapply(data, is.character, logical(1)))) {
    warning(
      "Möglicherweise wurden numerische Spalten wegen eines falschen Dezimaltrenners nicht korrekt eingelesen."
    )
  }
  
  # Check if the data is a tibble
  stopifnot(tibble::is_tibble(data))
  
  # Return the data
  return(data)
}