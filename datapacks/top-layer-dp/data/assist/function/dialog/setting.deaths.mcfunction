#> assist:dialog/setting.deaths

scoreboard players add @s assist.dialog.deaths 1
execute if score @s assist.dialog.deaths matches 4 run scoreboard players set @s assist.dialog.deaths 0
execute unless score @s assist.dialog.deaths matches 0 if score @s assist.dialog.deaths = @s assist.dialog.health run scoreboard players add @s assist.dialog.deaths 1
execute if score @s assist.dialog.deaths matches 4 run scoreboard players set @s assist.dialog.deaths 0
