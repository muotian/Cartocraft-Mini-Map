#> assist:gateway/core/sleep

scoreboard players operation $this assist.gateway.id = @s assist.gateway.id

execute unless score @s assist.gateway.active matches 1.. run function assist:gateway/core/notice.remove {notice:"activate"}
execute as @s[scores={assist.gateway.active=1..,assist.gateway.id=1..}] run function assist:gateway/core/notice.remove {notice:"teleport"}
execute as @s[scores={assist.gateway.active=1..,assist.gateway.id=0}] run function assist:gateway/core/notice.remove {notice:"shift"}
execute as @s[scores={assist.gateway.active=1..}] as @e[type=minecraft:item_display,distance=0..5,tag=assist.gateway.label] if score @s assist.gateway.id = $this assist.gateway.id run data merge entity @s {Glowing:0b}
execute as @s[scores={assist.gateway.active=3}] run function assist:gateway/menu/close
