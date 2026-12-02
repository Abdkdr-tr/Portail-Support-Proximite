# Commandes PowerShell utilisées au quotidien par le support de proximité
# (diagnostic des batteries et mise à jour des postes après masterisation).
# À exécuter dans une console PowerShell lancée en administrateur,
# section par section selon le besoin (et non le fichier entier d'un coup :
# la section 2 peut redémarrer le poste automatiquement).

# ---------------------------------------------------------------
# 1. Diagnostic de l'état de santé (SOH) d'une batterie
# ---------------------------------------------------------------
# Génère un rapport HTML détaillé (battery-report.html) dans le dossier courant.
powercfg /batteryreport

# Dans le rapport, relever "DESIGN CAPACITY" et "FULL CHARGE CAPACITY", puis :
#   Santé (%) = (Full Charge Capacity / Design Capacity) * 100
# Ce pourcentage remplace les appréciations subjectives ("Bon", "Moyen", "Faible")
# et sert à décider : remise en service, reconditionnement ou recyclage.

# ---------------------------------------------------------------
# 2. Mise à jour des pilotes et de Windows après masterisation
# ---------------------------------------------------------------
Install-Module PSWindowsUpdate
Import-Module PSWindowsUpdate
Install-WindowsUpdate -AutoReboot -AcceptAll -Verbose -WindowsUpdate -ForceDownload

# ---------------------------------------------------------------
# 3. En cas de blocage du service Windows Update
# ---------------------------------------------------------------
Stop-Service wuauserv
Start-Service wuauserv
Reset-WUComponents
