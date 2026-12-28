# tests_invalides.ps1
# Analyse chaque fichier de tests/invalides avec l'analyseur Glitch.
# Lancement, depuis PowerShell, dans le dossier du projet :
#   powershell -ExecutionPolicy Bypass -File .\tests_invalides.ps1

# Les chemins partent du dossier du script : il marche d'où qu'on le lance.
$projet = $PSScriptRoot

if (-not (Test-Path "$projet/build/Glitch.class")) {
    Write-Host "Projet non construit : lancer d'abord les commandes de la partie 1 du README."
    exit 1
}

foreach ($f in Get-ChildItem "$projet/tests/invalides/*.glitch") {
    java "-Dstdout.encoding=UTF-8" -cp "$projet/build" Glitch $f.FullName
    Write-Host ""
}
