#> assist:lobby/reset

function assist:lobby/door/reset_all
function assist:lobby/set_signs
function assist:credit/reset

fill -55 45 -401 -53 47 -401 minecraft:tinted_glass strict
setblock -54 46 -402 minecraft:pale_oak_button[face=wall,facing=north] strict

fill -55 44 -400 -53 44 -398 minecraft:air strict
fill -54 45 -399 -54 46 -399 minecraft:air strict
fill -54 44 -400 -54 44 -398 minecraft:moss_block strict

fill -55 44 -291 -53 44 -289 minecraft:air strict
fill -54 45 -290 -54 46 -290 minecraft:air strict

kill @e[type=minecraft:text_display,tag=assist.lobby.start_text]
kill @e[type=minecraft:text_display,tag=assist.lobby.tp_text]
kill @e[type=minecraft:text_display,tag=assist.lobby.tp_back_text]
kill @e[type=minecraft:interaction,tag=assist.lobby.blocker]

summon minecraft:text_display -53.5 47.0 -401.0 {Tags:["assist.lobby.start_text","al.refresh"],text:{translate:"assist.text.lobby.start",fallback:"Game Start"},Rotation:[180.0f,0.0f],alignment:"center",brightness:{block:15,sky:15},transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.0f,1.0f,1.0f],translation:[0.0f,-0.125f,0.001f]}}
