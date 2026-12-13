#> assist:info/sight_check.on

data merge entity @s {response:true}

execute on passengers as @s[type=minecraft:text_display,tag=assist.info.button] run data modify entity @s text merge value {color:"aqua",underlined:0b}
