#> assist:lobby/door/close

data merge entity @s {transformation:{scale:[1.0f,1.0f,1.0f],translation:[-0.5f,0.0f,-0.5f]}}
execute on passengers run data modify entity @s[tag=assist.lobby.door.hitbox] height set value 0.0f
playsound minecraft:block.barrel.open block @a ~ ~ ~ 0.5 0.75
