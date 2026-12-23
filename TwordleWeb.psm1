function TwordleWeb {$file = Join-Path $PSScriptRoot 'definitions.json'
$typeids = @{noun = 0; verb = 1; adjective = 2; interjection = 3; adverb = 4; plural = 5; preposition = 6; pronoun = 7; participle = 8; conjunction = 9}

Write-Host ""
function Show-Help {Write-Host -f cyan "Usage: TwordleWeb (start | stop | -help | -remove `"word`" | -type `"word`" `"type`" | -level `"word`" # | -update `"file.json`")`n"
Write-Host -f yellow "start" -n; Write-Host -f white "`t`t`tto start a local instance of Twordle using a Python web server."
Write-Host -f yellow "stop" -n; Write-Host -f white "`t`t`tto stop the local instance of Twordle."
Write-Host -f yellow "-help" -n; Write-Host -f white "`t`t`tto see this screen."
Write-Host -f yellow "-remove `"word`"" -n; Write-Host -f white "`t`tto remove a word from Definitions.json."
Write-Host -f yellow "-type `"word`" `"type`"" -n; Write-Host -f white "`tto update the type of a word (noun, verb, adjective, interjection, adverb, plural, preposition, pronoun, participle, conjunction)."
Write-Host -f yellow "-level `"word`" #" -n; Write-Host -f white "`t`tto update the commonality of a word, with 1 being the easiest, 3 being the most obscure."
Write-Host -f yellow "-update `"file.json`"" -n; Write-Host -f white "`tto import changes from a file, adding new words and updating existing."}

function Read-Definitions {if (!(Test-Path -LiteralPath $file -PathType Leaf)) {Write-Host -f yellow "File not found: $file.`n"; return}
$data = Get-Content -LiteralPath $file -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable
if ($null -eq $data -or $data -isnot [System.Collections.IDictionary]) {Write-Host -f yellow "definitions.json must contain a JSON object.`n"; return}
return ,$data}

function Save-Definitions($data) {$lines = foreach ($key in ($data.Keys | Sort-Object)) {$name = ConvertTo-Json -InputObject ([string]$key) -Compress
" ${name}:$($data[$key] | ConvertTo-Json -Compress -Depth 20)"}
$content = "{`n" + ($lines -join ",`n") + "`n}"
$null = $content | ConvertFrom-Json -AsHashtable -ErrorAction Stop
Copy-Item -LiteralPath $file -Destination "$file.bak" -Force -ErrorAction Stop
[System.IO.File]::WriteAllText($file, $content, [System.Text.UTF8Encoding]::new($false))}

try {$command = if ($args.Count -gt 0) {([string]$args[0]).ToLowerInvariant()} else {''}

switch ($command) {
'start' {if ($args.Count -ne 1) {Show-Help; Write-Host -f yellow "Invalid number of arguments.`n"; return}
$pidfile = Join-Path $PSScriptRoot 'twordle.pid'
$server = Start-Process py -ArgumentList '-m http.server 8000 --bind 127.0.0.1' -WorkingDirectory $PSScriptRoot -WindowStyle Hidden -PassThru
$server.Id | Set-Content $pidfile
Start-Sleep -Seconds 1
Start-Process 'http://127.0.0.1:8000'
Write-Host -f cyan "Twordle server started."}

'stop' {if ($args.Count -ne 1) {Show-Help; Write-Host -f yellow "Invalid number of arguments.`n"; return}
$pidfile = Join-Path $PSScriptRoot 'twordle.pid'
if (!(Test-Path $pidfile)) {Write-Host -f yellow "No Twordle server PID found.`n"; return}
$serverpid = Get-Content $pidfile
$server = Get-Process -Id $serverpid -ErrorAction SilentlyContinue
if ($server) {Stop-Process -Id $serverpid -Force
Write-Host -f cyan "Twordle server stopped."}
else {Write-Host -f yellow "Twordle server is not running."}
Remove-Item $pidfile -Force}

'-help' {if ($args.Count -ne 1) {Write-Host -f yellow "Invalid number of arguments.`n"; return}
Show-Help}

'-remove' {if ($args.Count -ne 2) {Show-Help; Write-Host -f yellow "Invalid number of arguments.`n"; return}
$word = ([string]$args[1]).ToLowerInvariant()
$json = Read-Definitions

if ($null -eq $json) {return}

if (!$json.Contains($word)) {Write-Host -f yellow "Entry not found: $word.`n"; return}
$null = $json.Remove($word)
Save-Definitions $json
Write-Host -f cyan "Removed: $word."}

'-type' {if ($args.Count -ne 3) {Show-Help; Write-Host -f yellow "Invalid number of arguments.`n"; return}
$word = ([string]$args[1]).ToLowerInvariant()
$type = ([string]$args[2]).ToLowerInvariant()

if (!$typeids.ContainsKey($type)) {Write-Host -f yellow "Invalid type: $type.`nValid types: $(($typeids.Keys | Sort-Object) -join ', ').`n"; return}
$json = Read-Definitions

if ($null -eq $json) {return}

if (!$json.Contains($word)) {Write-Host -f yellow "Entry not found: $word.`n"; return}
$previous = $json[$word][0]; $newtype = $typeids[$type]
$typeofprevious = ($typeids.Keys | Where-Object {$typeids[$_] -eq $previous} | Select-Object -First 1)

if ($previous -eq $newtype) {Write-Host -f yellow "$word already has type $type.`n"; return}
$json[$word][0] = $newtype
Save-Definitions $json
Write-Host -f cyan "Updated $word type: $typeofprevious($previous) -> $type($newtype)."}

'-level' {if ($args.Count -ne 3) {Show-Help; Write-Host -f yellow "Invalid number of arguments.`n"; return}
$word = ([string]$args[1]).ToLowerInvariant()
$level = 0

if (![int]::TryParse([string]$args[2], [ref]$level) -or $level -lt 1 -or $level -gt 3) {Write-Host -f yellow "Commonality must be 1, 2, or 3.`n"; return}
$json = Read-Definitions

if ($null -eq $json) {return}

if (!$json.Contains($word)) {Write-Host -f yellow "Entry not found: $word.`n"; return}
$previous = $json[$word][3]

if ($previous -eq $level) {Write-Host -f yellow "$word already has commonality $level`n"; return}
$json[$word][3] = $level
Save-Definitions $json
Write-Host -f cyan "Updated $word commonality: $previous -> $level."}

'-update' {if ($args.Count -ne 2) {Show-Help; Write-Host -f yellow "Invalid number of arguments.`n"; return}
$inputfile = [string]$args[1]

if (!(Test-Path -LiteralPath $inputfile -PathType Leaf)) {Write-Host -f yellow "Input file not found: $inputfile.`n"; return}
$updates = Get-Content -LiteralPath $inputfile -Raw -Encoding UTF8 | ConvertFrom-Json -AsHashtable

if ($null -eq $updates -or $updates -isnot [System.Collections.IDictionary]) {Write-Host -f yellow "Update file must contain a JSON object.`n"; return}
$json = Read-Definitions

if ($null -eq $json) {return}
$updated = 0; $added = 0; $removed = 0

foreach ($key in $updates.Keys) {if ($updates[$key][1] -ceq "REMOVE THIS.") {if ($json.Contains($key)) {$null = $json.Remove($key); $removed++}
continue;}

if ($json.Contains($key)) {$updated++} else {$added++}
$json[$key] = $updates[$key]}

if ($updated + $added + $removed -gt 0) {Save-Definitions $json}
Write-Host -f cyan "Updated entries: $updated"
Write-Host -f cyan "Added entries: $added"
Write-Host -f cyan "Removed entries: $removed"
Write-Host -f cyan "Total processed: $($updated + $added + $removed)"}

default {Show-Help
if ($command) {Write-Host -f yellow "Unknown command: $command."}}}}
catch {Write-Host -f yellow $_.Exception.Message; exit 1}
Write-Host ""}

Export-ModuleMember -function TwordleWeb
