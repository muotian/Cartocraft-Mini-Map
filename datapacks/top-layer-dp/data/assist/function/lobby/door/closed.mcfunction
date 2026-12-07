#> assist:lobby/door/closed

execute on passengers run data merge entity @s {response:1b}
tag @s remove assist.lobby.door.ignore
