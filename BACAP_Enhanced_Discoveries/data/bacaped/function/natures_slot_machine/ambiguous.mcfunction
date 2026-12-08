advancement revoke @s only bacaped:technical/natures_slot_machine/ambiguous
execute if entity @s[advancements={bacaped:farming/natures_slot_machine=true}] run return 0
# An unclassified tree breaks the sequence.
function bacaped:natures_slot_machine/reset
