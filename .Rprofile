setHook("rstudio.sessionInit", function(newSession) {
  if (is.null(rstudioapi::getActiveProject()))
    #message("Welcome to Project template created by Lukas Novak")
    rstudioapi::openProject(stringr::str_subset(list.files(), "Rproj")) 
  else (message("Welcome to Project template created by Lukas Novak"))
}, action = "append")

# if you want to add credentials very time when push or pull type this command:
system("git switch master")
system("git rebase")
system("git remote set-url origin https://gitlab.com/lukas.novak/perth_alexithymia_questionnaire_validation.git")
system("git config --global user.email \"lukasjirinovak@gmail.com\"")
system("git config --global user.name \"lukas.novak\"")



source("renv/activate.R")
 
# due to problems with installation, this package has to be instal by this way
# renv::install(paste0(getwd(),"/Packages/stringi_1.7.6.tgz")) # there is need to not inclde papaja in renv file
# renv::install(paste0(getwd(),"/Packages/knitr_1.39.tgz")) # there is need to not inclde papaja in renv file
# renv::install(paste0(getwd(),"/Packages/rmarkdown_2.14.tgz")) # there is need to not inclde papaja in renv file
# renv::install(paste0(getwd(),"/Packages/reshape2_1.4.4.tgz")) # there is need to not inclde papaja in renv file
# renv::install(paste0(getwd(),"/Packages/openxlsx_4.2.5.tgz")) # there is need to not inclde papaja in renv file
# renv::install(paste0(getwd(),"/Packages/car_3.1.0.tgz")) # there is need to not inclde papaja in renv file
# renv::install(paste0(getwd(),"/Packages/xfun_0.31.tgz")) # there is need to not inclde papaja in renv file
# renv::install(paste0(getwd(),"/Packages/psychtoolbox-master.zip")) # there is need to not inclde papaja in renv file
# renv::install(paste0(getwd(),"/Packages/bslib_0.3.1.tgz")) # there is need to not inclde papaja in renv file

# renv::install(paste0(getwd(),"/Packages/papaja-devel.zip")) # there is need to not inclde papaja in renv file
# renv::install(paste0(getwd(),"/Packages/tinylabels_0.2.3.tgz")) # there is need to not inclde papaja in renv file

# packages=c("psych","lavaan","base","foreign","Routliers","MVN",
#            "parameters","semPlot","devtools",
#            "corx","effectsize","qwraps2","ggstatsplot","devtools",
#            "rticles","ICC.Sample.Size","tidyverse","osfr","gtsummary","magrittr",
#            "huxtable","equaltestMI","rcompanion","ufs","semTools","semPlot","insight",
#            "flextable","janitor","FSA","xfun","tinytex","worcs",
#            "qgraph",
#            "bootnet",
#            "mgm",
#            "igraph",
#            "data.table","later",
#            "dplyr",
#            "stringr","docxtractr")

# renv::install(packages)
# 
# renv::activate()
# Sys.setenv(R_REMOTES_STANDALONE="true")
# if(!"devtools" %in% rownames(installed.packages())) install.packages("devtools")
# renv::install("https://cran.r-project.org/src/contrib/Archive/MissMech/MissMech_1.0.2.tar.gz")
# library(MissMech)
# 
# renv::restore(prompt = F)
# 
# #################################################################xxxxxx[]
# # if the function below is not functioning, it is neccessary to write into the console the two following commands: 
# # 1. 
# # in this command there is need to change user name in this case: lukas.novak
# # system("git config --global user.name \"lukas.novak\"")
# 
# # 2. 
# # in this command there is need to change user email adress in this case: lukasjirinovak@gmail.com
# # system("git config --global user.email \"lukasjirinovak@gmail.com\"")
# 
# # auto_save_push = function(interval = 10) { # autosave of script and push every x(10) seconds
# #   msg = timestamp(prefix = "Auto save ", suffix = "", quiet = T) # date and time 
# #   cmd = sprintf("git commit -m\"%s\"",msg) # paste but into the CMD line - stinger can not be used 
# #   invisible(rstudioapi::documentSave(rstudioapi::getActiveDocumentContext()$id)) # autosave of script
# #   invisible(system("git pull",show.output.on.console = F)) 
# #   invisible(system("git add --all",show.output.on.console = F))
# #   invisible(system(cmd, show.output.on.console = F))
# #   invisible(system("git push",show.output.on.console = F))
# #   later::later(auto_save_push, interval) # loop 
# # }
# 
# 
# setHook("rstudio.sessionInit", function(newSession) {
#   if (newSession)
#     message("Welcome to Project template created by Lukas Novak")
#   auto_save_push()
# }, action = "append")
# 
# # Stop, when pandoc is not present
# {
#   if (rmarkdown::pandoc_available()) 
#   { 
#     cat("Luckily, pandoc version", as.character(rmarkdown::pandoc_version()), "is available!\n") 
#   }
#   else { stop("There is need to instal pandoc 2.13 version! please instal it from: https://github.com/jgm/pandoc/releases/tag/2.13")}
# }
# 
# # lapply(packages, library, character.only = TRUE) # for some reason this has to be off otherwise packages are loaded twice
# 
# # .Last <- function(){
# #   (rmarkdown::pandoc_convert("IRI_validation.docx", to = "pdf", output = "IRI_validation.pdf"))
# # }
# 
# 
# # .Last = function () {
# #   if(length(list.files("C:/Program Files", "soffice.exe", recursive=TRUE,
# #                        full.names=TRUE, include.dirs=TRUE)) == 0) { 
# #     rmarkdown::pandoc_convert("IRI_validation.docx", to = "pdf", output = "IRI_validation.pdf")
# #     } else
# #       {
# #     present.path <- paste0(getwd(),"/IRI_validation.docx")
# #     
# #     office.path <- list.files("C:/Program Files", "soffice.exe", recursive=TRUE,
# #                               full.names=TRUE, include.dirs=TRUE)
# #     # convert power-point to pdf
# #     library(docxtractr)
# #     convert_to_pdf(present.path,
# #                    pdf_file = paste0(getwd(),"/IRI_validation.pdf"))
# #       }
# #   }
# 
