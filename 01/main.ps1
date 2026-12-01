$hashtable = @{}

foreach ($line in Get-Content "input.txt") {
  if ($hashtable.ContainsKey($line)) {
      $hashtable[$line]++
  } else {
      $hashtable[$line] = 1
  }
}

$ordered = $hashtable.GetEnumerator() | Sort-Object -Property Value -Descending
$top3 = $ordered | Select-Object -First 3
$bottom3 = $ordered | Select-Object -Last 3

$part1 = [int]$top3[0].Key * [int]$top3[1].Key * [int]$top3[2].Key
Write-Host "Part 1 = $part1"

$part2 = [int]$bottom3[0].Key * [int]$bottom3[1].Key * [int]$bottom3[2].Key
Write-Host "Part 2 = $part2"
