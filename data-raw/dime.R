library(here)
library(fs)

dime_link <- "https://github.com/rostools/r-cubed-intermediate/raw/refs/heads/main/data/dime.zip"

# download.file(dime_link, destfile = here("data-raw/dime.zip"))

unzip(
  here("data-raw/dime.zip"),
  exdir = here("data-raw/dime/")
)

# fs::dir_tree("data-raw/")

usethis::use_git_ignore("data-raw/dime/")

r3::check_project_setup_intermediate()
