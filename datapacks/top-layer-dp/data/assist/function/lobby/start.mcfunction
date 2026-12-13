#> assist:lobby/start

advancement revoke @s only assist:lobby.start

kill @e[type=minecraft:text_display,tag=assist.lobby.start_text]
summon minecraft:text_display -53.5 46.5 -398.5 {Tags:["assist.lobby.tp_text","al.refresh"],text:{translate:"assist.text.lobby.tp",fallback:"Teleport"},Rotation:[180.0f,0.0f],alignment:"center",billboard:"vertical",brightness:{block:15,sky:15},transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.0f,1.0f,1.0f],translation:[0.0f,-0.125f,0.0f]}}
summon minecraft:text_display -53.5 46.5 -289.5 {Tags:["assist.lobby.tp_back_text","al.refresh"],text:{translate:"assist.text.lobby.tp_back",fallback:"Back to Lobby"},Rotation:[180.0f,0.0f],alignment:"center",billboard:"vertical",brightness:{block:15,sky:15},transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.0f,1.0f,1.0f],translation:[0.0f,-0.125f,0.0f]}}

execute positioned -55 45 -401 run function assist:lobby/blocker.summon
execute positioned -54 45 -401 run function assist:lobby/blocker.summon
execute positioned -53 45 -401 run function assist:lobby/blocker.summon
execute positioned -55 46 -401 run function assist:lobby/blocker.summon
execute positioned -54 46 -401 run function assist:lobby/blocker.summon
execute positioned -53 46 -401 run function assist:lobby/blocker.summon
execute positioned -55 47 -401 run function assist:lobby/blocker.summon
execute positioned -54 47 -401 run function assist:lobby/blocker.summon
execute positioned -53 47 -401 run function assist:lobby/blocker.summon

execute store result score $block_drops assist.dummy run gamerule minecraft:block_drops
gamerule minecraft:block_drops false
setblock -54 46 -402 minecraft:air destroy
fill -55 45 -401 -53 47 -401 minecraft:air destroy

fill -55 44 -400 -53 44 -398 minecraft:tinted_glass destroy
setblock -54 45 -399 minecraft:reinforced_deepslate replace
setblock -54 46 -399 minecraft:pale_oak_button[face=floor,facing=south] replace

fill -55 44 -291 -53 44 -289 minecraft:white_stained_glass replace
setblock -54 45 -290 minecraft:reinforced_deepslate replace
setblock -54 46 -290 minecraft:pale_oak_button[face=floor,facing=south] replace

execute if score $block_drops assist.dummy matches 1 run gamerule minecraft:block_drops true
