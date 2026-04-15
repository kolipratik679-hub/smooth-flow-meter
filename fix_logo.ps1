$files = Get-ChildItem -Path . -Filter *.html -Recurse
$count = 0
foreach ($file in $files) {
    if ($file.FullName -match "wp-json|feed") { continue }
    $content = Get-Content $file.FullName -Raw
    
    $pattern = '(?s)(<div class="elementor-element elementor-element-0ec1758[^>]*>).*?(<img[^>]*src="([^"]*wp-content/uploads/2025/09/sf-logo\.png)"[^>]*>).*?(</div>)'
    
    $match = [regex]::Match($content, $pattern)
    if ($match.Success) {
        $imgSrc = $match.Groups[3].Value
        
        # Determine prefix for href based on src
        $prefix = ""
        if ($imgSrc.StartsWith("../../")) {
            $prefix = "../../"
        } elseif ($imgSrc.StartsWith("../")) {
            $prefix = "../"
        }
        
        $href = $prefix + "index.html"
        
        # The new inner content with proper link wrapper
        $newInner = "`n`t`t`t`t`t`t`t`t<a href=`"$href`">`n`t`t`t`t`t`t`t`t`t" + $match.Groups[2].Value + "`n`t`t`t`t`t`t`t`t</a>`n`t`t`t`t`t`t`t"
        
        $replacement = $match.Groups[1].Value + $newInner + $match.Groups[4].Value
        
        $newContent = $content.Substring(0, $match.Index) + $replacement + $content.Substring($match.Index + $match.Length)
        
        Set-Content -Path $file.FullName -Value $newContent
        $count++
    }
}
Write-Host "Updated logos in $count files."
