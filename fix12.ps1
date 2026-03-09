$ErrorActionPreference = "Stop"

$ffFile = "free-fire-download.html"

if (Test-Path $ffFile) {
    $content = [System.IO.File]::ReadAllText($ffFile, [System.Text.Encoding]::UTF8)
    
    # Remove the version selector button group
    $selectorPattern = '(?s)<div class="version-selector">.*?</div>'
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, $selectorPattern, "")

    # We want to keep the downloads grid but remove the "version-32bit" and "version-beta" wrappers so they display normally together
    
    # We will search for all <div class="download-card" ... > blocks and recreate the Downloads Grid manually
    $cards = [System.Text.RegularExpressions.Regex]::Matches($content, '(?s)<div class="download-card".*?</div>\s*</div>\s*</div>')
    
    $combinedGrid = "<div class=`"downloads-grid`">`n"
    foreach ($card in $cards) {
        $combinedGrid += $card.Value + "`n`n"
    }
    $combinedGrid += "</div>"

    # Replace the entire <main> content with our new combined grid
    $mainPattern = '(?s)(<main class="page-content"[^>]*>).*?(</main>)'
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, $mainPattern, "`$1`n    $combinedGrid`n`$2")

    [System.IO.File]::WriteAllText($ffFile, $content, [System.Text.Encoding]::UTF8)
    Write-Host "Removed version selector and merged grids in $ffFile"
}
