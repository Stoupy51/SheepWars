
#> sheepwars:v2.5.3/load/tick_verification
#
# @within	#minecraft:tick
#

execute if score #sheepwars.major load.status matches 2 if score #sheepwars.minor load.status matches 5 if score #sheepwars.patch load.status matches 3 run function sheepwars:v2.5.3/tick

