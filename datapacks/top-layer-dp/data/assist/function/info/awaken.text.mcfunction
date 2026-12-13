#> assist:info/awaken.text

data merge entity @s[type=minecraft:text_display,tag=!assist.info.name] {start_interpolation:0,transformation:{scale:[1.0f,1.0f,1.0f]}}
data merge entity @s[type=minecraft:text_display,tag=assist.info.name] {start_interpolation:0,transformation:{scale:[1.5f,1.5f,1.5f]}}
execute on passengers run function assist:info/awaken.text
