# Make sure you have these packages listed in your package's DESCRIPTION file under "Imports"
#' @importFrom dplyr mutate bind_rows select slice rename_with if_else case_when group_by ungroup n row_number all_of filter lead
#' @importFrom tibble tibble
#' @importFrom stringr str_detect str_remove
#' @importFrom purrr map_df
#' @importFrom tidyr fill

#' Create a Formatted Summary Table from 'dynamic' Package Objects
#'
#' @description
#' This function aggregates one or more DFI objects from the 'dynamic' package
#' into a single, publication-ready tibble.
#'
#' For cleaner presentation, each model's name is displayed only once. The function
#' can also add an empty separator row between models to improve readability.
#'
#' In simple terms, the 'Magnitude' of misspecification indicates the
#' **size of the simulated error** for each DFI level (e.g., the standardized
#' value of a missing cross-loading that was used in the simulation to generate
#' that cutoff).
#'
#' @param ... A series of DFI objects (e.g., `DFI_model_one`, `DFI_model_two`)
#'   created by functions like `dynamic::cfaHB()` or `dynamic::cfaOne()`.
#' @param show_magnitude A logical value. If `TRUE` (the default), the 'Magnitude'
#'   column is included in the output table. Set to `FALSE` to hide it.
#' @param show_fitted_model A logical value. If `TRUE` (the default), the
#'   'Fitted Model' row containing the empirical results from your data is
#'   included. Set to `FALSE` to show only the DFI cutoff levels.
#' @param add_separator_rows A logical value. If `TRUE`, a blank row of `NA`
#'   values is added between each model's data block for visual separation.
#'   Defaults to `FALSE`.
#' @param add_interpretation A logical value. If `TRUE`, adds an 'Interpretation'
#'   column that provides a qualitative label for the fit of the user's model.
#'   **Warning:** This feature uses fixed, conventional cutoffs (Hu & Bentler, 1999)
#'   and is provided for comparative purposes only. The primary purpose of the
#'   'dynamic' package is to *avoid* relying on such generalized rules. The DFI
#'   cutoffs generated for your specific model are the most appropriate benchmark.
#' @param remove_duplicated_model_names A logical value. If `TRUE`, removes duplicated model name
#'   if `FALSE` it will keep duplicated model names for further processing  
#'
#' @return A formatted tibble (`tbl_df`) summarizing the DFI results for all
#'   provided models, ready for reporting.
#'
#' @references
#' Hu, L. T., & Bentler, P. M. (1999). Cutoff criteria for fit indexes in
#' covariance structure analysis: Conventional criteria versus new alternatives.
#' *Structural Equation Modeling: A Multidisciplinary Journal, 6*(1), 1-55.
#'
#' @export
#'
#' @examples
#' \dontrun{
#' # This is a conceptual example. You would first create these objects
#' # using the 'dynamic' package, e.g.:
#' # DFI_model_1 <- dynamic::cfaHB(fit_object_1)
#' # DFI_model_2 <- dynamic::cfaHB(fit_object_2)
#'
#' # Get the default table
#' # create_dynamic_table(DFI_model_1, DFI_model_2)
#'
#' # Add the visual separator row between models
#' # create_dynamic_table(DFI_model_1, DFI_model_2, add_separator_rows = TRUE)
#'
#' # Hide the fitted model row and add separators
#' # create_dynamic_table(DFI_model_1, DFI_model_2, show_fitted_model = FALSE, add_separator_rows = TRUE)
#' }
create_dynamic_table <- function(models,
                                 show_magnitude = TRUE,
                                 show_fitted_model = TRUE,
                                 add_separator_rows = FALSE,
                                 remove_duplicated_model_names = TRUE,
                                 add_interpretation = FALSE) {
  
  # Capture the DFI objects and their variable names cleanly
  # Ensure models is a character vector
  if (!is.character(models)) {
    stop("`models` must be a character vector of object names, e.g., c('DFI_ONE', 'DFI_TWO').")
  }
  
  # Retrieve the actual objects from the environment
  dfi_objects <- mget(models, envir = parent.frame())
  model_names <- models
  # dfi_objects <- list(...)
  # model_names <- sapply(substitute(list(...))[-1], deparse)
  
  # Helper function to process each DFI object
  process_dfi_object <- function(dfi_object, model_name) {
    cutoffs_matrix <- dfi_object$cutoffs
    cutoffs_rownames <- rownames(cutoffs_matrix)
    level_rows <- which(stringr::str_detect(cutoffs_rownames, "^Level-"))
    
    if ("Magnitude" %in% colnames(cutoffs_matrix)) {
      magnitude_col <- as.character(cutoffs_matrix[level_rows, "Magnitude"])
    } else {
      magnitude_col <- rep(NA_character_, length(level_rows))
    }
    
    cutoffs_clean <- tibble::tibble(
      Misspecification = cutoffs_rownames[level_rows],
      SRMR = as.numeric(cutoffs_matrix[level_rows, "SRMR"]),
      RMSEA = as.numeric(cutoffs_matrix[level_rows, "RMSEA"]),
      CFI = as.numeric(cutoffs_matrix[level_rows, "CFI"]),
      Magnitude = magnitude_col
    )
    
    empirical_fit_clean <- dfi_object$fit %>%
      dplyr::rename_with(stringr::str_trim) %>%
      dplyr::select(SRMR, RMSEA, CFI) %>%
      dplyr::mutate(
        Misspecification = "Fitted Model",
        Magnitude = NA_character_,
        .before = 1
      ) %>%
      dplyr::select(Misspecification, SRMR, RMSEA, CFI, Magnitude)
    
    combined_data <- dplyr::bind_rows(cutoffs_clean, empirical_fit_clean) %>%
      dplyr::mutate(Model = stringr::str_remove(model_name, "^DFI_"), .before = 1)
    
    return(combined_data)
  }
  
  # Process all DFI objects into one single, raw table
  raw_table <- purrr::map_df(seq_along(dfi_objects), ~ process_dfi_object(dfi_objects[[.x]], model_names[.x]))
  
  # --- APPLY FORMATTING AND OPTIONS ---
  
  # 1. Conditionally filter out the 'Fitted Model' row
  if (!show_fitted_model) {
    raw_table <- dplyr::filter(raw_table, Misspecification != "Fitted Model")
  }
  
  # 2. Conditionally add the Interpretation column
  if (add_interpretation) {
    if (!show_fitted_model) {
      warning("`add_interpretation` is TRUE, but `show_fitted_model` is FALSE. Cannot add interpretation without the fitted model row. Ignoring.")
      # Add an empty column to maintain structure if needed later
      raw_table$Interpretation <- NA_character_
    } else {
      raw_table <- raw_table %>%
        dplyr::mutate(
          Interpretation = dplyr::if_else(
            Misspecification == "Fitted Model",
            dplyr::case_when(
              RMSEA <= 0.06 & CFI >= 0.95 & SRMR <= 0.08 ~ "Good",
              RMSEA <= 0.08 & CFI >= 0.90 & SRMR <= 0.10 ~ "Acceptable",
              TRUE ~ "Poor"
            ),
            NA_character_
          )
        )
    }
  }
  
  # 3. Conditionally remove the Magnitude column
  if (!show_magnitude) {
    raw_table <- dplyr::select(raw_table, -Magnitude)
  }
  
  # 4. Final formatting for model names and optional separators
  final_table <- raw_table %>%
    # Group by the model name to handle each block separately
    dplyr::group_by(Model) %>%
    # Conditionally add a separator row after each group if requested
    dplyr::group_modify(~ {
      if (add_separator_rows) {
        # Create an NA row that matches the structure of the current data
        separator <- .x[NA, ][1, ]
        dplyr::bind_rows(.x, separator)
      } else {
        .x
      }
    }) %>%
    dplyr::ungroup() %>%
    # Remove the final separator row if it exists
    dplyr::slice(1:(if(add_separator_rows) dplyr::n() - 1 else dplyr::n()))
  
  if (remove_duplicated_model_names == TRUE) {
    final_table <- final_table %>% 
      # Now, clean up the model name column for presentation
      dplyr::mutate(
        Model = dplyr::if_else(is.na(dplyr::lag(Model)) | dplyr::lag(Model) != Model, Model, "")
      )
  }
  
  return(final_table)
}