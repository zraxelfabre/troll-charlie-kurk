# Script PowerShell pour changer le fond d'écran
# Usage: irm https://raw.githubusercontent.com/TON_USER/TON_REPO/main/set-wallpaper.ps1 | iex

Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
using Microsoft.Win32;

public class Wallpaper {
    [DllImport("user32.dll", CharSet = CharSet.Auto)]
    public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni);
    
    public const int SPI_SETDESKWALLPAPER = 0x0014;
    public const int SPIF_UPDATEINIFILE = 0x01;
    public const int SPIF_SENDCHANGE = 0x02;
    
    public static void SetWallpaper(string path) {
        SystemParametersInfo(SPI_SETDESKWALLPAPER, 0, path, SPIF_UPDATEINIFILE | SPIF_SENDCHANGE);
    }
}
"@

# URL de l'image (tu dois héberger ton image sur GitHub ou ailleurs)
$imageUrl = "https://raw.githubusercontent.com/zraxelfabre/troll-charlie-kurk/main/images.jpg"

# Chemin de sauvegarde local
$savePath = "$env:TEMP\wallpaper_charlie.jpg"

try {
    Write-Host "📥 Téléchargement de l'image..." -ForegroundColor Cyan
    
    # Télécharger l'image
    Invoke-WebRequest -Uri $imageUrl -OutFile $savePath -UseBasicParsing
    
    Write-Host "✅ Image téléchargée !" -ForegroundColor Green
    Write-Host "🖼️  Application du fond d'écran..." -ForegroundColor Cyan
    
    # Appliquer le fond d'écran
    [Wallpaper]::SetWallpaper($savePath)
    
    Write-Host "🎉 Fond d'écran changé avec succès !" -ForegroundColor Green
    Write-Host "😂 CHARLIE KIRK IS WATCHING YOU" -ForegroundColor Yellow
    
} catch {
    Write-Host "❌ Erreur: $_" -ForegroundColor Red
}
