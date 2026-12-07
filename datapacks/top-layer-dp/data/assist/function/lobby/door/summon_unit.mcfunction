#> assist:lobby/door/summon_unit

execute align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:block_display ~ ~ ~ {Tags:["assist.lobby.door","assist.lobby.door.new"],Passengers:[{id:"minecraft:interaction",Tags:["assist.lobby.door","assist.button"],width:1.01f,height:1.0f,response:1b}],block_state:{Name:"minecraft:quartz_block"},interpolation_duration:20,transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.0f,1.0f,1.0f],translation:[-0.5f,0.0f,-0.5f]},brightness:{block:0,sky:15}}

execute as @e[type=minecraft:block_display,tag=assist.lobby.door.new] at @s run function assist:lobby/door/init
