#> assist:lobby/door/summon_unit

execute align xyz positioned ~0.5 ~ ~0.5 run summon minecraft:block_display ~ ~ ~ \
  {Tags:["assist.lobby.door","assist.lobby.door.new"],block_state:{Name:"minecraft:quartz_block"},brightness:{block:15,sky:15},interpolation_duration:20,transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.0f,1.0f,1.0f],translation:[-0.5f,0.0f,-0.5f]},Passengers:[\
    {id:"minecraft:interaction",Tags:["assist.lobby.door","assist.button"],width:1.01f,height:1.0f,response:1b},\
    {id:"minecraft:interaction",Tags:["assist.lobby.door","assist.lobby.door.hitbox"],width:0.0f,height:0.0f,Passengers:[\
      {id:"minecraft:shulker",Tags:["assist.lobby.door","assist.lobby.door.hitbox"],NoAI:1b,Silent:1b,Invulnerable:1b,DeathLootTable:"minecraft:empty",active_effects:[{id:"minecraft:invisibility",amplifier:0b,duration:-1,show_particles:0b},{id:"minecraft:resistance",amplifier:4b,duration:-1,show_particles:0b}]}\
    ]}\
  ]}

execute as @e[type=minecraft:block_display,tag=assist.lobby.door.new] at @s run function assist:lobby/door/init
