#> assist:dialog/setting.done

execute as @s[scores={assist.dialog.diff=1}] run difficulty easy
execute as @s[scores={assist.dialog.diff=2}] run difficulty normal
execute as @s[scores={assist.dialog.diff=3}] run difficulty hard

execute as @s[scores={assist.dialog.keep=0}] run gamerule minecraft:keep_inventory false
execute as @s[scores={assist.dialog.keep=1}] run gamerule minecraft:keep_inventory true

execute as @s[scores={assist.dialog.nreg=0}] run gamerule minecraft:natural_health_regeneration false
execute as @s[scores={assist.dialog.nreg=1}] run gamerule minecraft:natural_health_regeneration true

execute as @s[scores={assist.dialog.imrs=0}] run gamerule minecraft:immediate_respawn false
execute as @s[scores={assist.dialog.imrs=1}] run gamerule minecraft:immediate_respawn true

execute as @s[scores={assist.dialog.pvp=0}] run gamerule minecraft:pvp false
execute as @s[scores={assist.dialog.pvp=1}] run gamerule minecraft:pvp true

execute as @s[scores={assist.dialog.lbar=0}] run gamerule minecraft:locator_bar false
execute as @s[scores={assist.dialog.lbar=1}] run gamerule minecraft:locator_bar true

scoreboard objectives setdisplay sidebar
scoreboard objectives setdisplay list
scoreboard objectives setdisplay below_name

execute as @s[scores={assist.dialog.deaths=1}] run scoreboard objectives setdisplay sidebar assist.death_count
execute as @s[scores={assist.dialog.deaths=2}] run scoreboard objectives setdisplay list assist.death_count
execute as @s[scores={assist.dialog.deaths=3}] run scoreboard objectives setdisplay below_name assist.death_count
scoreboard players operation $system assist.dialog.deaths = @s assist.dialog.deaths

execute as @s[scores={assist.dialog.health=1}] run scoreboard objectives setdisplay sidebar assist.health
execute as @s[scores={assist.dialog.health=2}] run scoreboard objectives setdisplay list assist.health
execute as @s[scores={assist.dialog.health=3}] run scoreboard objectives setdisplay below_name assist.health
scoreboard players operation $system assist.dialog.health = @s assist.dialog.health

dialog show @s assist:main

function assist:dialog/setting.option
tellraw @a "================================"
tellraw @a ""
tellraw @a {translate:"options.generic_value",with:[{translate:"options.difficulty"},{nbt:"setting.difficulty",storage:"assist:dialog",interpret:1b}]}
tellraw @a {translate:"options.generic_value",with:[{translate:"assist.text.setting.keep_inventory"},{nbt:"setting.keep_inventory",storage:"assist:dialog",interpret:1b}]}
tellraw @a {translate:"options.generic_value",with:[{translate:"gamerule.minecraft.natural_health_regeneration"},{nbt:"setting.natural_health_regeneration",storage:"assist:dialog",interpret:1b}]}
tellraw @a {translate:"options.generic_value",with:[{translate:"gamerule.minecraft.immediate_respawn"},{nbt:"setting.immediate_respawn",storage:"assist:dialog",interpret:1b}]}
tellraw @a {translate:"options.generic_value",with:[{translate:"gamerule.minecraft.pvp"},{nbt:"setting.pvp",storage:"assist:dialog",interpret:1b}]}
tellraw @a {translate:"options.generic_value",with:[{translate:"assist.text.setting.locator_bar"},{nbt:"setting.locator_bar",storage:"assist:dialog",interpret:1b}]}
tellraw @a {translate:"options.generic_value",with:[{translate:"assist.text.setting.deaths"},{nbt:"setting.deaths",storage:"assist:dialog",interpret:1b}]}
tellraw @a {translate:"options.generic_value",with:[{translate:"assist.text.setting.health"},{nbt:"setting.health",storage:"assist:dialog",interpret:1b}]}
tellraw @a ""
tellraw @a "================================"
tellraw @a ""
tellraw @a {translate:"assist.text.setting.notice"}
tellraw @a ""
tellraw @a "================================"
