#> assist:lobby/door/close

data merge entity @s {transformation:{scale:[1.0f,1.0f,1.0f],translation:[-0.5f,0.0f,-0.5f]}}
setblock ~ ~ ~ minecraft:barrier
playsound minecraft:block.barrel.open block @a ~ ~ ~ 0.5 0.75
