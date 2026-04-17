# Script to fix French accents in all HTML files
$files = Get-ChildItem -Path . -Include *.html -Recurse

$replacements = @{
    '  ' = 'é';
    '  ' = 'è';
    '  ' = 'ê';
    '  ' = 'ë';
    '  ' = 'à';
    '  ' = 'â';
    '  ' = 'ä';
    '  ' = 'ù';
    '  ' = 'û';
    '  ' = 'ü';
    '  ' = 'ï';
    '  ' = 'î';
    '  ' = 'ô';
    '  ' = 'ö';
    '  ' = 'ç';
    '  ' = 'œ';
    '  ' = 'É';
    '  ' = 'È';
    '  ' = 'Ê';
    '  ' = 'Ë';
    '  ' = 'À';
    '  ' = 'Â';
    '  ' = 'Ä';
    '  ' = 'Ù';
    '  ' = 'Û';
    '  ' = 'Ü';
    '  ' = 'Ï';
    '  ' = 'Î';
    '  ' = 'Ô';
    '  ' = 'Ö';
    '  ' = 'Ç';
    '  ' = 'Œ';
}

foreach ($file in $files) {
    try {
        $content = [System.IO.File]::ReadAllText($file.FullName)
        
        foreach ($key in $replacements.Keys) {
            $content = $content -replace [regex]::Escape($key), $replacements[$key]
        }
        
        [System.IO.File]::WriteAllText($file.FullName, $content, [System.Text.UTF8Encoding]::new($false))
        Write-Host "Fixed: $($file.Name)"
    }
    catch {
        Write-Host "Error processing $($file.Name): $_"
    }
}

Write-Host "`n✅ All French accents have been fixed!"
