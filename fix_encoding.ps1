$baseDir = "c:\Users\tigerm\Desktop\project\TGR SITE WEB\page"
$htmlFiles = @(
    "index.html",
    "development.html",
    "emulators.html",
    "free-fire-download.html",
    "free-panels.html",
    "projects-csharp-cpp.html"
)

$langSwitcherHtml = @"
                <div class="lang-switcher">
                    <select id="langSelect" onchange="changeLanguage(this.value)">
                        <option value="en">English</option>
                        <option value="fr">Français</option>
                        <option value="es">Español</option>
                        <option value="ar">العربية</option>
                    </select>
                </div>
"@

$utf8NoBom = New-Object System.Text.UTF8Encoding($False)

foreach ($filename in $htmlFiles) {
    $filepath = Join-Path -Path $baseDir -ChildPath $filename
    
    if (Test-Path -Path $filepath) {
        # Read content
        $content = Get-Content -Path $filepath -Raw -Encoding UTF8
        
        # Manually fix the mojibake inserted by previous step
        $content = $content -replace "FranÃ§ais", "Français"
        $content = $content -replace "EspaÃ±ol", "Español"
        $content = $content -replace "Ø§Ù„Ø¹Ø±Ø¨ÙŠØ©", "العربية"
        $content = $content -replace "``n                <div class=""lang-switcher"">", "`n                <div class=""lang-switcher"">"
        
        # Write back content explicitly in UTF-8 No BOM
        [System.IO.File]::WriteAllText($filepath, $content, $utf8NoBom)
        Write-Host "Fixed encoding in $($filename)"
    }
}
Write-Host "Done"
