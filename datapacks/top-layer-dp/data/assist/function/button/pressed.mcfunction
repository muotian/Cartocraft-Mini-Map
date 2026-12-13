#> assist:button/pressed

execute as @s[tag=assist.button.ignore] run return 0

execute as @s[tag=assist.gateway] run function assist:gateway/button/pressed
execute as @s[tag=assist.info] run function assist:info/pressed with entity @s data
execute as @s[tag=assist.lobby.door] run function assist:lobby/door/pressed
