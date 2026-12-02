$instructions = Get-Content "input.txt"
$waypoints = "roygbv"
$index = 0
$distance = 0

$waypointsLong = "rvbgyo"
$instructionsLong = @()

# rearrange instructions to achieve longest distance
foreach ($waypoint in $waypointsLong.ToCharArray()) {
  $count = [Regex]::Matches($instructions, $waypoint).Count
  for ($i = 0; $i -lt $count; $i++) {
    $instructionsLong += $waypoint
  }
}

# execute the rearranged instructions the same way we did in part 1
foreach ($char in $instructionsLong) {
  do {
    if (++$index -ge $waypoints.Length) {
      $index = 0
    }
    $distance++
  }
  while ($waypoints[$index] -ne $char)
}

Write-Host "Distance = $distance"
