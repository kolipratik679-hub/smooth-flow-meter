$content = Get-Content "maintanance.html" -Raw
$matches = [regex]::Matches($content, "(?s)<header.*?</header>")
if ($matches.Count -eq 0) {
    $matches = [regex]::Matches($content, '(?s)class="ekit-template-content-markup ekit-template-content-header".*?</nav>')
}
Write-Host "Length: $($matches[0].Length)"
