# Yu-Gi-Oh! Legacy of the Duelist (2015) — Enter Macro

Macro légère en Batch + PowerShell qui répète la touche **Entrée** (`VK_RETURN`) afin d'accélérer certains menus ou ouvertures/invocations répétitives sur **Yu-Gi-Oh! Legacy of the Duelist (2015)**.

## Raccourcis
- **F8** : Démarrer / Mettre en pause
- **Fin (End)** : Arrêter et fermer le script

## Utilisation
1. Télécharge ou clone le dépôt.
2. Garde `lancer_macro.bat` et `yugioh.ps1` dans le **même dossier**.
3. Double-clique sur `lancer_macro.bat`.

## Notes
- Windows / PowerShell uniquement (`user32.dll` via `Add-Type`).
- Certains jeux en plein écran exclusif ou anti-cheats peuvent ignorer `keybd_event` (tester en mode fenêtré / sans bordures si besoin).
- À utiliser uniquement hors ligne / en solo.
