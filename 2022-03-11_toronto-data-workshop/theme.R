library(xaringanthemer)

base_colour <- "#1E3765" # mcmaster maroon
# serif_font <- "STIX Two Text"
mono_font <- "Roboto Mono"
# font <- "Barlow"
# font <- "Noto Sans SC"
# font <- "Roboto Sans"
font <- "Fira Sans"

style_mono_accent(
  base_color = base_colour, # mint
  # title_slide_background_image = ,
  header_font_google = google_font(font, "100"),
  text_font_google  = google_font(font, "300"),
  code_font_google   = google_font(mono_font),
  code_inline_color = base_colour,
  code_highlight_color = "#f2f2f2", # light grey
  code_inline_background_color = "#f2f2f2", # light grey
  header_h3_font_size = "1.25rem",
  table_border_color = "#FFFFFF",
  table_row_border_color = "#FFFFFF",
  table_row_even_background_color = "#FFFFFF",
)

## set plot theme to match slide theme
theme_set(theme_xaringan())