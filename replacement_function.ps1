# Old project
$docker_user_old = "737823971"
$docker_project_old = "eee"
$docker_project_and_user_old = "737823971/eee:latest"
$full_project_name_old = "pokus2"

# New project
$docker_user_new = "lukasjirinovak"
$docker_project_new = "paqvalidation"
$docker_project_and_user_new = "lukasjirinovak/paqvalidation:latest"
$full_project_name_new = "Validation of the Perth Alexithymia Questionnaire in the Czech environment" 
#############################################################################################xxx

# Script from: 
# https://stackoverflow.com/questions/2837785/powershell-script-to-find-and-replace-for-all-files-with-a-specific-extension

Write-Host "Replacing in PowerShell files"
$configFiles = Get-ChildItem . *project_start.ps1 -rec
foreach ($file in $configFiles)
{
    (Get-Content $file.PSPath) |
    Foreach-Object { $_ -replace $docker_project_and_user_old, $docker_project_and_user_new } |
    Set-Content $file.PSPath
}

Write-Host "Replacing in yaml files"
$configFiles = Get-ChildItem . *.yml -rec
foreach ($file in $configFiles)
{
    (Get-Content $file.PSPath) |
    Foreach-Object { $_ -replace "/$docker_project_and_user_old", "/$docker_project_and_user_new" } |
    Set-Content $file.PSPath
}

Write-Host "Replacing also in yaml files"
$configFiles = Get-ChildItem . *.yml -rec
foreach ($file in $configFiles)
{
    (Get-Content $file.PSPath) |
    Foreach-Object { $_ -replace $docker_user_old, $docker_user_new } |
    Set-Content $file.PSPath
}

Write-Host "Replacing also in yaml files - round three"
$configFiles = Get-ChildItem . *.yml -rec
foreach ($file in $configFiles)
{
    (Get-Content $file.PSPath) |
    Foreach-Object { $_ -replace $docker_project_old, $docker_project_new } |
    Set-Content $file.PSPath
}

Write-Host "Replacing in markdown files"
$configFiles = Get-ChildItem . *.md -rec
foreach ($file in $configFiles)
{
    (Get-Content $file.PSPath) |
    Foreach-Object { $_ -replace $full_project_name_old, $full_project_name_new } |
    Set-Content $file.PSPath
}

Write-Host "Replacinf of old names finished succesfully, you can close PowerShell window now"

PowerShell -NoExit 
