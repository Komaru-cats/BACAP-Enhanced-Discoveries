# Check the horizontal distance to the respawn point.
$execute positioned $(x) ~ $(z) if entity @s[distance=10000..] run advancement grant @s only bacaped:building/home_away_from_home
