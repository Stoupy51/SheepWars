
#> sheepwars:sheeps/summon/abordage
#
# @executed	as the player & at current position
#
# @within	sheepwars:right_click/all
#
# @description		Summons a sheep with tag "abordage" and launches it in the direction the player is looking at.
#

# Summon the sheep
summon sheep ^ ^1 ^1 {Tags:["sheepwars.sheep","sheepwars.abordage","sheepwars.new","sheepwars.to_ride"],Color:0,DeathLootTable:"sheepwars:empty"}

# Store player's rotation
data modify storage sheepwars:main Rotation set from entity @s Rotation

# Execute as the sheep the function that will launch it
execute as @e[tag=sheepwars.new] at @s run function sheepwars:utils/launch_entity_in_direction

# Ride the sheep and remove the "to_ride" tag
ride @s dismount
ride @s mount @n[tag=sheepwars.to_ride]
tag @e[tag=sheepwars.to_ride] remove sheepwars.to_ride

# Protect the rider from a fall it did not choose, until it lands again
attribute @s safe_fall_distance modifier add sheepwars:abordage 1024 add_value
tag @s add sheepwars.abordage_rider

# Success
scoreboard players set #success sheepwars.data 1

