#> assist:gateway/core/awaken

scoreboard players operation $this assist.gateway.id = @s assist.gateway.id

execute unless score @s assist.gateway.active matches 1.. unless score $notice_activate assist.gateway matches 1.. run function assist:gateway/core/notice_activate
execute as @s[scores={assist.gateway.active=1..,assist.gateway.id=1..}] unless score $notice_teleport assist.gateway matches 1.. run function assist:gateway/core/notice_teleport
execute as @s[scores={assist.gateway.active=1..,assist.gateway.id=0}] unless score $notice_shift assist.gateway matches 1.. if score $count assist.gateway matches 3.. run function assist:gateway/core/notice_shift
execute as @s[scores={assist.gateway.active=1..}] as @e[type=minecraft:item_display,distance=0..5,tag=assist.gateway.label] if score @s assist.gateway.id = $this assist.gateway.id run data merge entity @s {Glowing:1b}
