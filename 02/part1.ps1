$instructions = Get-Content "input.txt"
$waypoints = "roygbv"
$index = 0
$distance = 0

foreach ($char in $instructions.ToCharArray()) {
  do {
    if (++$index -ge $waypoints.Length) {
      $index = 0
    }
    $distance++
  }
  while ($waypoints[$index] -ne $char)
}

Write-Host "Distance = $distance"
