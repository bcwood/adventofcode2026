$array = @()

# read file into 2D array
foreach ($line in Get-Content "input.txt") {
  $array += $line
}

$height = $array.Length
$width = $array[0].Length
$count = 0

for ($x = 0; $x -lt $width - 1; $x++) {
  for ($y = 0; $y -lt $height - 1; $y++) {
    
    if ($array[$y][$x] -eq "#") {
      # find the next tree to the right
      for ($x2 = $x + 1; $x2 -lt $width; $x2++) {
        if ($array[$y][$x2] -eq "#") {
          $diff = $x2 - $x
          $y2 = $y + $diff
          # check for trees at the other corners of the square
          if ($y2 -lt $height -and $array[$y2][$x] -eq "#" -and $array[$y2][$x2] -eq "#") {
            $count++
          }
        }
      }
    }
  }
}

Write-Output "Count = $count"
