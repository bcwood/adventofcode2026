$array = @()

# read file into 2D array
foreach ($line in Get-Content "input.txt") {
  $array += $line
}

$height = $array.Length
$width = $array[0].Length
$count = 0
$trees = [System.Collections.Generic.List[object]]::new()

# first build a list of all the trees
for ($y = 0; $y -lt $height; $y++) {
  for ($x = 0; $x -lt $width; $x++) {
    if ($array[$y][$x] -eq "#") {
      $trees.Add(@{ X = $x; Y = $y })
    }
  }
}

# loop through each tree, treating it as the top corner of a potential square
for ($i = 0; $i -lt $trees.Count; $i++) {
  $top = $trees[$i]
  for ($j = $i + 1; $j -lt $trees.Count; $j++) {
    $right = $trees[$j]
    $dx = $right.X - $top.X
    $dy = $right.Y - $top.Y
    if ($dx -le 0) {
      continue
    }

    $leftX = $top.X - $dy
    $leftY = $top.Y + $dx
    $bottomX = $right.X - $dy
    $bottomY = $right.Y + $dx

    if ($leftX -ge 0 -and $bottomY -lt $height -and $array[$leftY][$leftX] -eq "#" -and $array[$bottomY][$bottomX] -eq "#") {
      $count++
    }
  }
}

Write-Output "Count = $count"
