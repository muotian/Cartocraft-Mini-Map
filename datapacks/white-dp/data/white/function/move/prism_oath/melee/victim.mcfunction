
execute if score @s white.move.prism_oath.cd matches 1.. run return fail

scoreboard players set @s white.move.prism_oath.cd 5

# extra damage -> enchantment/move/prism_oath.json
scoreboard players add @s white.move.prism_oath.count 1
execute if score @s white.move.prism_oath.count matches 10.. run scoreboard players set @s white.move.prism_oath.count 9

# extra oath (health > 75%)
execute store result score #health white.main run data get entity @s Health 100
execute store result score #max_health white.main run attribute @s max_health get 75
execute if score #health white.main > #max_health white.main run scoreboard players set #extra_oath white.main 1

# fx
particle minecraft:sculk_soul ~ ~1 ~ 0.2 0.4 0.2 0.05 2 force
function white:move/prism_oath/melee/count_disp/use