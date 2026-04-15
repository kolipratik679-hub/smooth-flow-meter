$files = Get-ChildItem -Path . -Filter *.html -Recurse
foreach ($file in $files) {
    if ($file.FullName -match "wp-json|feed") { continue }
    $content = Get-Content $file.FullName -Raw

    $content = $content -replace '(?s)<style id="global-fixes">.*?</style>', ''
    
    $fixes = @"
<style id="global-fixes">
/* Global Background Updates */
body, .site-content, .ast-container, #content, .elementor-page { background-color: #FFFFFF !important; }
#content .elementor-section:nth-of-type(even), #content .e-con.e-parent:nth-of-type(even) { background-color: #FAF2EB !important; }
/* Fix mobile dropdown z-index */
.ekit-template-content-header, .elementor-nav-menu--dropdown, .ast-main-header-wrap { position: relative; z-index: 99999 !important; }
/* Ensure logo visibility */
.ekit-template-content-header img { max-width: 100%; height: auto; display: block; opacity: 1 !important; visibility: visible !important; }
</style>
</head>
"@
    
    $content = $content -replace '</head>', $fixes
    Set-Content -Path $file.FullName -Value $content
}
