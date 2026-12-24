#> assist:lobby/door/closed

execute on passengers run data merge entity @s[tag=assist.button] {response:1b}
execute on passengers on passengers run attribute @s minecraft:scale base set 1.0
tag @s remove assist.lobby.door.ignore
