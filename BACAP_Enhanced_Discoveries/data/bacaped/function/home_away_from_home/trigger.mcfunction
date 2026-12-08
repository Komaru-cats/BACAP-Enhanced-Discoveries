advancement revoke @s only bacaped:technical/home_away_from_home

# Check if the player successfully entered the sleeping state.
execute unless data entity @s sleeping_pos run return 0

# Require an existing respawn point in the Overworld.
execute unless dimension minecraft:overworld run return 0
execute unless data entity @s respawn.pos run return 0
execute if data entity @s respawn.dimension unless entity @s[nbt={respawn:{dimension:"minecraft:overworld"}}] run return 0

# Read the respawn coordinates.
data modify storage bacaped:home_away_from_home x set from entity @s respawn.pos[0]
data modify storage bacaped:home_away_from_home z set from entity @s respawn.pos[2]

execute at @s run function bacaped:home_away_from_home/check_distance with storage bacaped:home_away_from_home
