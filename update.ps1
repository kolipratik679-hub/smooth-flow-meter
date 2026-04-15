$files = Get-ChildItem -Path . -Filter *.html -Recurse
$newAddress = "Globe Estate, Plot No. C-9, Unit No. 120, 1st Floor,`n`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`tMIDC Industrial Area, Phase 1, Vikas Naka,`n`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`tNew Kalyan Road, Khambalpada, Dombivli (East) – 421203,`n`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`t`tDist. Thane, Maharashtra"
# The exact replacement logic might need a simpler string for indentation. Let's just use the original tabs/spaces from index.html.
$spaces = "														"
$newAddress = "Globe Estate, Plot No. C-9, Unit No. 120, 1st Floor,`n" + $spaces + "MIDC Industrial Area, Phase 1, Vikas Naka,`n" + $spaces + "New Kalyan Road, Khambalpada, Dombivli (East) – 421203,`n" + $spaces + "Dist. Thane, Maharashtra"

$count = 0
foreach ($file in $files) {
    if ($file.FullName -like "*\wp-json\*") { continue }
    $content = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    if ($content -match "(?s)Globe Estate.*?Maharashtra") {
        $content = $content -replace "(?s)Globe Estate.*?Maharashtra", $newAddress
        [System.IO.File]::WriteAllText($file.FullName, $content, [System.Text.Encoding]::UTF8)
        $count++
    }
}
Write-Host "Updated address in $count files."

$css = @"
`n
/* Global Background Updates */
body, .site-content, .ast-container, #content, .elementor-page {
    background-color: #FFFFFF !important;
}

/* Subtle Alternate Section Background */
.elementor-section:nth-of-type(even), 
.e-con.e-parent:nth-of-type(even) {
    background-color: #FAF2EB !important;
}
"@

Add-Content -Path "css\index.css" -Value $css
Write-Host "Appended CSS to css\index.css"
