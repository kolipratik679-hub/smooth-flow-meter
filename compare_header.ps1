$file1 = Get-Content "index.html" -Raw
$file2 = Get-Content "maintanance.html" -Raw
$pattern = '(?s)class="ekit-template-content-markup ekit-template-content-header".*?</nav>'

$match1 = [regex]::Match($file1, $pattern)
$match2 = [regex]::Match($file2, $pattern)

if ($match1.Success -and $match2.Success) {
    if ($match1.Value -eq $match2.Value) {
        Write-Host "Headers are EXACTLY identical."
    } else {
        Write-Host "Headers differ! Lengths: index:$($match1.Value.Length) maintanance:$($match2.Value.Length)"
    }
} else {
    Write-Host "Header not found in one of the files."
}
