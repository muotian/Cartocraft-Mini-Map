#> assist:lobby/door/init

data modify storage assist:lobby door set value {this:{uuid:""},neighbors:[]}
function gu:generate
data modify storage assist:lobby door.this.uuid set from storage gu:main out
execute positioned ~-1 ~ ~ as @e[type=minecraft:block_display,tag=assist.lobby.door,distance=0..0.5] run function assist:lobby/door/set_neighbor
execute positioned ~1 ~ ~ as @e[type=minecraft:block_display,tag=assist.lobby.door,distance=0..0.5] run function assist:lobby/door/set_neighbor
execute positioned ~ ~-1 ~ as @e[type=minecraft:block_display,tag=assist.lobby.door,distance=0..0.5] run function assist:lobby/door/set_neighbor
execute positioned ~ ~1 ~ as @e[type=minecraft:block_display,tag=assist.lobby.door,distance=0..0.5] run function assist:lobby/door/set_neighbor
execute positioned ~ ~ ~-1 as @e[type=minecraft:block_display,tag=assist.lobby.door,distance=0..0.5] run function assist:lobby/door/set_neighbor
execute positioned ~ ~ ~1 as @e[type=minecraft:block_display,tag=assist.lobby.door,distance=0..0.5] run function assist:lobby/door/set_neighbor
data modify entity @s data set from storage assist:lobby door

tag @s remove assist.lobby.door.new

setblock ~ ~ ~ minecraft:barrier
