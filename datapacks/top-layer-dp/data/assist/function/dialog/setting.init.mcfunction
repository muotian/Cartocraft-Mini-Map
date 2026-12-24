#> assist:dialog/setting.init

execute store result score @s assist.dialog.diff run difficulty
execute store result score @s assist.dialog.keep run gamerule minecraft:keep_inventory
execute store result score @s assist.dialog.nreg run gamerule minecraft:natural_health_regeneration
execute store result score @s assist.dialog.imrs run gamerule minecraft:immediate_respawn
execute store result score @s assist.dialog.pvp run gamerule minecraft:pvp
execute store result score @s assist.dialog.lbar run gamerule minecraft:locator_bar
scoreboard players operation @s assist.dialog.deaths = $system assist.dialog.deaths
scoreboard players operation @s assist.dialog.health = $system assist.dialog.health

function assist:dialog/setting.option
function assist:dialog/setting.dialog with storage assist:dialog setting
