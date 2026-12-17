
#> sheepwars:v2.5.2/load/enumerate
#
# @within	#sheepwars:enumerate
#

# If current major is too low, take this whole version, so an older version's minor and patch do not stay
execute unless score #sheepwars.major load.status matches 2.. run scoreboard players set #sheepwars.patch load.status 2
execute unless score #sheepwars.major load.status matches 2.. run scoreboard players set #sheepwars.minor load.status 5
execute unless score #sheepwars.major load.status matches 2.. run scoreboard players set #sheepwars.major load.status 2

# If current minor is too low, take this minor and its patch (only if major is correct)
execute if score #sheepwars.major load.status matches 2 unless score #sheepwars.minor load.status matches 5.. run scoreboard players set #sheepwars.patch load.status 2
execute if score #sheepwars.major load.status matches 2 unless score #sheepwars.minor load.status matches 5.. run scoreboard players set #sheepwars.minor load.status 5

# If current patch is too low, set it to the current patch (only if major and minor are correct)
execute if score #sheepwars.major load.status matches 2 if score #sheepwars.minor load.status matches 5 unless score #sheepwars.patch load.status matches 2.. run scoreboard players set #sheepwars.patch load.status 2

