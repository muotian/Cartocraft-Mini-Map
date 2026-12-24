#> assist:info/sleep.text

execute as @s[type=minecraft:text_display] run data merge entity @s {start_interpolation:0,transformation:{scale:[0.0f,0.0f,0.0f]}}
execute as @s[type=minecraft:item_display] run data merge entity @s {start_interpolation:0,transformation:{scale:[0.0f,0.0f,0.0f]}}
execute on passengers run function assist:info/sleep.text
