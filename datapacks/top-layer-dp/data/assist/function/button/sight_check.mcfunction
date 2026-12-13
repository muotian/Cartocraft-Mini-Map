#> assist:button/sight_check

execute as @s[tag=assist.gateway.core,scores={assist.gateway.active=1..}] unless score @s assist.gateway.active matches 1 unless score @s assist.gateway.active matches 3 run return 0

tag @s add assist.button.this

execute as @s[tag=assist.gateway] as @a[distance=0..3] if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{type_specific:{type:"minecraft:player",looking_at:{nbt:"{Tags:[\"assist.button.this\"]}"}}}} unless score @s assist.gateway.timer matches 1.. run tag @s add assist.button.looking_at
execute as @s[tag=!assist.gateway] as @a[distance=0..5] if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{type_specific:{type:"minecraft:player",looking_at:{nbt:"{Tags:[\"assist.button.this\"]}"}}}} run tag @s add assist.button.looking_at
execute store success score $this assist.button.looked_at if entity @a[tag=assist.button.looking_at]

execute if score $this assist.button.looked_at matches 1 unless score @s assist.button.looked_at matches 1 run function assist:button/sight_check.on
execute if score $this assist.button.looked_at matches 0 unless score @s assist.button.looked_at matches 0 run function assist:button/sight_check.off
scoreboard players operation @s assist.button.looked_at = $this assist.button.looked_at

execute as @s[tag=assist.gateway.core,scores={assist.button.looked_at=1}] if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{periodic_tick:3}} run particle minecraft:end_rod ~ ~0.5 ~ 1 1 1 0 1 normal @a[tag=assist.button.looking_at]

tag @s remove assist.button.this
tag @a remove assist.button.looking_at
