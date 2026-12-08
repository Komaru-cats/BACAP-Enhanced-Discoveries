# Initialize scores for players who have not grown a tree yet.
scoreboard players add @s bacaped_natures_slot_machine_prev 0
scoreboard players add @s bacaped_natures_slot_machine_prev2 0

# Complete the advancement if the last three colors are distinct.
$execute if score @s bacaped_natures_slot_machine_prev matches 1..3 if score @s bacaped_natures_slot_machine_prev2 matches 1..3 unless score @s bacaped_natures_slot_machine_prev = @s bacaped_natures_slot_machine_prev2 unless score @s bacaped_natures_slot_machine_prev matches $(color) unless score @s bacaped_natures_slot_machine_prev2 matches $(color) run return run function bacaped:natures_slot_machine/complete

# Shift the sliding window even when a color repeats.
scoreboard players operation @s bacaped_natures_slot_machine_prev2 = @s bacaped_natures_slot_machine_prev
$scoreboard players set @s bacaped_natures_slot_machine_prev $(color)
