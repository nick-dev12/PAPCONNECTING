$url = "https://papconnecting.net/nos-references-2/"
$response = Invoke-WebRequest -Uri $url -UseBasicParsing
$content = $response.Content

# Extraire les images
$images = [regex]::Matches($content, '<img[^>]+src="([^"]+)"') | ForEach-Object { $_.Groups[1].Value }

# Extraire les liens
$links = [regex]::Matches($content, '<a[^>]+href="([^"]+)"') | ForEach-Object { $_.Groups[1].Value }

Write-Host "=== IMAGES ==="
$images | ForEach-Object { Write-Host $_ }

Write-Host "`n=== LINKS ==="
$links | ForEach-Object { Write-Host $_ }

# Sauvegarder dans un fichier
$images | Out-File -FilePath "references_images.txt" -Encoding UTF8
$links | Out-File -FilePath "references_links.txt" -Encoding UTF8

