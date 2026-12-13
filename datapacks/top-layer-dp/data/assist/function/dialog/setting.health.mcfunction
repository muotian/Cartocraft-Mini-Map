#> assist:dialog/setting.health

scoreboard players add @s assist.dialog.health 1
execute if score @s assist.dialog.health matches 4 run scoreboard players set @s assist.dialog.health 0
execute unless score @s assist.dialog.health matches 0 if score @s assist.dialog.health = @s assist.dialog.deaths run scoreboard players add @s assist.dialog.health 1
execute if score @s assist.dialog.health matches 4 run scoreboard players set @s assist.dialog.health 0
