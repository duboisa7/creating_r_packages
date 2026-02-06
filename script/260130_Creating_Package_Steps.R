# 1 ==== CREATE PACKAGE ========================================================

usethis::create_package("~/Documents/GitHub/DemoPack")

usethis::use_mit_license()

# 2 ==== CREATE FUNCTION =======================================================

usethis::use_r("standardize_ids")


## function to paste in
standardize_ids <- function(df, var) {
  
  df |>
    dplyr::mutate(
      std_id = stringr::str_replace_all(
        {{ var }},
        "[^\\p{d}]",
        ""
      ),
      std_id = dplyr::if_else(
        nchar(.data$std_id) < 9,
        stringr::str_pad(.data$std_id, width = 9, pad = "0", side = "left"),
        .data$std_id
      )
    )
}



# 3 ===== BASIC FUNCTION AND DEPENDENCY DOCUMENTATION ==========================


usethis::use_package("stringr")
usethis::use_package("dplyr")
usethis::use_import_from("rlang", ".data") # will prompt if we want to create package-level documentation (alt. use usethis::use_package_doc() first)

## writes package-level and function-level .md documentation (e.g. ?DemoPack ?mutate)
devtools::document()


# Code --> Insert Roxygen Skeleton

#' Standardizes IDs to match main data repository format
#'
#' @param df dataframe containing ID variable
#' @param var name of the ID variable
#'
#' @returns A dataframe with a new variable column "std_id" that contains the standardized IDs
#' @export
#'
#' @examples
#' sample_data <- as.data.frame(list(
#'   id = c("123"," 0 123","00-123","0123","000456789","``3456","3456"),
#'   name = c(
#'   "ABC Incorporated","AlphaBravoCharlie Inc.","abc inc","AlfaBravoCharlie Incorp",
#'   "DEF Company","ghi services","ghi sercives")
#'   ), stringsAsFactors = FALSE)
#'
#' standardize_ids(sample_data, id)
#'


## Save .R file

devtools::document()

# 4 ====== SIMULATE PACKAGE INSTALL AND LIBRARY LOAD ===========================

devtools::load_all()

sample_data <- as.data.frame(
  list(
    id = c("123"," 0 123","00-123","0123","000456789","``3456","3456"),
    name = c("ABC Incorporated","AlphaBravoCharlie Inc.","abc inc","AlfaBravoCharlie Incorp",
    "DEF Company","ghi services","ghi sercives")
    ), stringsAsFactors = FALSE)

sample_data |> standardize_ids(id)


# 5 ===== CHECK PACKAGE ========================================================

devtools::check()

# ===== INSTALL PACKAGE ======================================================

devtools::install("~/Documents/GitHub/DemoPack")
