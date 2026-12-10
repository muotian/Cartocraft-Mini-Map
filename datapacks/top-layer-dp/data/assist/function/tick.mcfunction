#> assist:tick

execute as @a unless score @s assist.dialog.trigger matches 0 at @s run function assist:dialog/trigger

execute as @a[scores={assist.gateway.timer=1..}] at @s run function assist:gateway/player/tp_timer

data remove storage assist:jump_pad data
execute as @e[type=minecraft:marker,tag=assist.booster] at @s if entity @a[distance=..30] run function assist:booster/tick
execute as @e[type=minecraft:marker,tag=assist.jump_pad] at @s positioned ~-30 ~-30 ~-30 if entity @a[dx=59,dy=319,dz=59] positioned as @s run function assist:jump_pad/tick
execute as @e[type=minecraft:interaction,tag=assist.gateway.core] at @s run function assist:gateway/core/tick
execute as @e[type=minecraft:interaction,tag=assist.info.note] at @s if entity @a[distance=..30] run function assist:info/tick
execute as @e[type=minecraft:interaction,tag=assist.button,tag=!assist.button.ignore] at @s run function assist:button/sight_check
