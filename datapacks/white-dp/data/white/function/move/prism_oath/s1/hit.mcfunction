
execute store result score #attack_damage white.main run attribute @s attack_damage get 100

tag @s add white.atker.owner
execute as @e[tag=white.victim,distance=..8] at @s run function white:move/prism_oath/s1/attack
tag @s remove white.atker.owner

data remove storage white:temp dmg
