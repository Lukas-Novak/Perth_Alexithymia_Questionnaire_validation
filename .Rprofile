setHook("rstudio.sessionInit", function(newSession) {
  if (is.null(rstudioapi::getActiveProject()))
    #message("Welcome to Project template created by Lukas Novak")
    rstudioapi::openProject(stringr::str_subset(list.files(), "Rproj")) 
  else (message("Welcome to Project template created by Lukas Novak"))
}, action = "append")

# if you want to add credentials very time when push or pull type this command:
system("git remote set-url origin https://gitlab.com/lukas.novak/pokus2.git")

system("git config --global user.email \"lukasjirinovak@gmail.com\"")
system("git config --global user.name \"lukas.novak\"")

#
