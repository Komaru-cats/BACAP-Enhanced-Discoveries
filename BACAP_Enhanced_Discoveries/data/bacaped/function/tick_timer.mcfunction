# Air Battle
execute as @a[gamemode=!spectator,scores={bacaped_air_battle=1..},advancements={bacaped:weaponry/air_battle=false}] at @s if predicate bacaped:reset_air_battle run scoreboard players set @s bacaped_air_battle 0

# Dead Carnival
execute as @a[gamemode=!spectator,advancements={bacaped:challenges/dead_carnival=false}] run advancement revoke @s only bacaped:challenges/dead_carnival


# Secret Passage
# Uses distance=..4 for reliable entity-section lookup on 4x4 paintings,
# then delegates exact AABB overlap to secret_passage_check.
execute as @e[type=player,advancements={bacaped:building/secret_passage=false},gamemode=!spectator] at @s if entity @e[type=minecraft:painting,distance=..4] if function bacaped:secret_passage_check run advancement grant @s only bacaped:building/secret_passage

# The Gravity of the Situation
execute as @a[gamemode=!spectator, advancements={bacaped:mining/the_gravity_of_the_situation=false}] at @s if entity @e[type=falling_block,distance=..16] run function bacaped:mob_collections/the_gravity_of_the_situation_check

# Betweenkill, Between-Betweenkill
execute as @a[scores={bacaped_kill_tick_count=8..}, advancements={bacaped:monsters/betweenkill=false}] run advancement grant @s only bacaped:monsters/betweenkill
execute as @a[scores={bacaped_kill_tick_count=50..}, advancements={bacaped:monsters/between_betweenkill=false}] run advancement grant @s only bacaped:monsters/between_betweenkill
scoreboard players set @a[scores={bacaped_kill_tick_count=1..}] bacaped_kill_tick_count 0

# Persistent Fighters
execute as @a[advancements={bacaped:end/persistent_fighters=false}, scores={bacaped_persistent_fighters=1..}, predicate=!bacaped:is_under_levitation_effect] run scoreboard players set @s bacaped_persistent_fighters 0
execute as @a[advancements={bacaped:end/persistent_fighters=false}, scores={bacaped_persistent_fighters=5..}, predicate=bacaped:is_under_levitation_effect] run advancement grant @s only bacaped:end/persistent_fighters
