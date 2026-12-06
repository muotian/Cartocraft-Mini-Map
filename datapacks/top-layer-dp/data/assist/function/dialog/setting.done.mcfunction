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
