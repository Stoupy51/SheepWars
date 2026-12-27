
#> sheepwars:v2.5.4/tick
#
# @within	sheepwars:v2.5.4/load/tick_verification
#

# Global tick
scoreboard players add #global_tick sheepwars.data 1

# Make disappear vehicle less "chercheur_rider"
execute as @e[type=husk,tag=sheepwars.chercheur_rider,predicate=!sheepwars:has_vehicle] run function sheepwars:sheeps/final/disappear

# Remove levitation effect if no sheep is nearby and has been launched up
execute as @a[tag=sheepwars.launched_in_air,nbt={active_effects:[{id:"minecraft:levitation"}]}] at @s unless entity @e[tag=sheepwars.sismique,distance=..6] run function sheepwars:sheeps/final/remove_levitation

# Give the fall damage back to abordage riders once down and off the sheep (who leaves it in the air still reads as on ground)
execute as @a[tag=sheepwars.abordage_rider,predicate=!sheepwars:has_vehicle,predicate=sheepwars:is_on_ground] at @s unless block ~ ~-.1 ~ air run function sheepwars:sheeps/abordage_landed

# Sheep management
execute as @e[type=sheep,tag=sheepwars.sheep] at @s run function sheepwars:sheeps/tick_sheep

# Intergalactique markers
execute as @e[type=marker,tag=sheepwars.intergalactique_marker] at @s run function sheepwars:sheeps/active/intergalactique/marker_tick

# Magic wools
execute as @e[type=marker,tag=sheepwars.magic_wool] at @s run function sheepwars:magic_wool/tick

