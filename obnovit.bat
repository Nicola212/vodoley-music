@echo off
chcp 65001 > nul
powershell -Command "$genres = @('Лирика','Шансон','Рок','Электронная'); foreach ($g in $genres) { if (!(Test-Path $g)) { New-Item -ItemType Directory -Name $g | Out-Null } }; $list = @(); Get-ChildItem -Filter *.mp3 | ForEach-Object { $list += [PSCustomObject]@{ file = $_.Name; genre = 'Разное' } }; foreach ($g in $genres) { Get-ChildItem -Path $g -Filter *.mp3 | ForEach-Object { $list += [PSCustomObject]@{ file = ($g + '/' + $_.Name); genre = $g } } }; if ($list.Count -eq 0) { $json = '[]' } elseif ($list.Count -eq 1) { $json = '[' + ($list | ConvertTo-Json -Compress) + ']' } else { $json = ($list | ConvertTo-Json -Compress) }; Set-Content -Path 'tracks.js' -Value ('window.TRACK_LIST = ' + $json + ';') -Encoding UTF8"
echo Готово! Папки жанров проверены, все песни добавлены на сайт.
pause
