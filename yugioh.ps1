Add-Type @"
using System;
using System.Runtime.InteropServices;

public class KeyboardSimulator {
    [DllImport("user32.dll")]
    public static extern void keybd_event(byte bVk, byte bScan, uint dwFlags, UIntPtr dwExtraInfo);

    [DllImport("user32.dll")]
    public static extern short GetAsyncKeyState(int vKey);
}
"@

$VK_RETURN = 0x0D  # Touche Entree
$VK_F8     = 0x77  # Touche F8 (Demarrer / Pause)
$VK_END    = 0x23  # Touche Fin (Quitter)
$KEYUP     = 0x0002

$actif = $false

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  MACRO YU-GI-OH! PRETE                   " -ForegroundColor Cyan
Write-Host "  [F8]  : Demarrer / Mettre en pause      " -ForegroundColor White
Write-Host "  [Fin] : Fermer le script                " -ForegroundColor White
Write-Host "==========================================" -ForegroundColor Cyan

while ($true) {
    if ([KeyboardSimulator]::GetAsyncKeyState($VK_F8) -band 0x8000) {
        $actif = -not $actif
        if ($actif) { Write-Host ">>> EN COURS (Spam Entree)..." -ForegroundColor Green }
        else { Write-Host ">>> EN PAUSE" -ForegroundColor Yellow }
        Start-Sleep -Milliseconds 300
    }

    if ([KeyboardSimulator]::GetAsyncKeyState($VK_END) -band 0x8000) {
        break
    }

    if ($actif) {
        [KeyboardSimulator]::keybd_event($VK_RETURN, 0x1C, 0, [UIntPtr]::Zero)
        Start-Sleep -Milliseconds 50
        [KeyboardSimulator]::keybd_event($VK_RETURN, 0x1C, $KEYUP, [UIntPtr]::Zero)
        Start-Sleep -Milliseconds 100
    } else {
        Start-Sleep -Milliseconds 20
    }
}