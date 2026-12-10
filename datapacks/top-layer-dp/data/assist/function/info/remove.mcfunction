#> assist:info/remove

$execute as @e[type=minecraft:interaction,tag=assist.info.note] if data entity @s data{area:$(area)} run function assist:info/remove.cascade
