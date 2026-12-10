#> assist:info/sight_check.off

data merge entity @s {response:false}

execute on passengers as @s[type=minecraft:text_display,tag=assist.info.button] run data modify entity @s text merge value {color:"white",underlined:1b}
