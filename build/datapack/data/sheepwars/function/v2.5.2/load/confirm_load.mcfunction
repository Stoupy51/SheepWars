
#> sheepwars:v2.5.2/load/confirm_load
#
# @within	sheepwars:v2.5.2/load/valid_dependencies
#

# Confirm load
tellraw @a[tag=convention.debug] {"text":"[Loaded SheepWars v2.5.2]","color":"green"}
scoreboard players set #sheepwars.loaded load.status 1
function sheepwars:v2.5.2/load/set_items_storage

# Chunk of the barrel used to draw random sheep
execute in minecraft:overworld run forceload add -30000000 1600

## Scoreboards
# Data scoreboard for math and stuff
scoreboard objectives add sheepwars.data dummy
scoreboard objectives add sheepwars.cooldown dummy

# Previous color reminder
scoreboard objectives add sheepwars.previous_color dummy

# Additional
scoreboard objectives add sheepwars.launched_count dummy

# Team with no collision
team add sheepwars.sheeps
team modify sheepwars.sheeps collisionRule never

