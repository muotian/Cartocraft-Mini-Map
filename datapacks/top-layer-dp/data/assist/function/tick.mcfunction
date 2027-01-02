#> assist:tick

execute as @a unless score @s assist.dialog.trigger matches 0 at @s run function assist:dialog/trigger

execute as @a[scores={assist.gateway.timer=1..}] at @s run function assist:gateway/player/tp_timer

execute as @e[type=minecraft:sheep] if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{type_specific:{type:"minecraft:sheep",sheared:true}}} run item replace entity @s saddle with minecraft:saddle[minecraft:enchantments={"assist:sys/game_design":1}]

tag @a remove assist.lobby.inside
execute positioned -58.5 45.0 -410.5 as @a[dx=9,dy=3,dz=9] run tag @s add assist.lobby.inside
execute as @a[tag=assist.lobby.inside,tag=!assist.lobby.adventure,gamemode=survival] run function assist:lobby/adventure.on
execute as @a[tag=!assist.lobby.inside,tag=assist.lobby.adventure] run function assist:lobby/adventure.off
execute as @a[tag=assist.lobby.adventure,gamemode=!adventure] run function assist:lobby/adventure.off

data remove storage assist:jump_pad data
execute as @e[type=minecraft:marker,tag=assist.booster] at @s if entity @a[distance=..30] run function assist:booster/tick
execute as @e[type=minecraft:marker,tag=assist.jump_pad] at @s positioned ~-30 ~-30 ~-30 if entity @a[dx=59,dy=319,dz=59] positioned as @s run function assist:jump_pad/tick
execute as @e[type=minecraft:interaction,tag=assist.gateway.core] at @s run function assist:gateway/core/tick
execute as @e[type=minecraft:interaction,tag=assist.info.note] at @s run function assist:info/tick
execute as @e[type=minecraft:interaction,tag=assist.button,tag=!assist.button.ignore] at @s run function assist:button/sight_check

execute positioned -54.0 50.0 -404.0 run tp @a[dx=0,dy=0,dz=0] -53.5 45.0 -403.5
