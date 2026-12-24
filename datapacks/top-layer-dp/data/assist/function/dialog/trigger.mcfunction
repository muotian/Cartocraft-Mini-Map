#> assist:dialog/trigger

execute as @s[scores={assist.dialog.trigger=-1}] run dialog clear @s
execute as @s[scores={assist.dialog.trigger=1}] run function assist:dialog/setting.init
execute as @s[scores={assist.dialog.trigger=10}] run function assist:dialog/setting.done
execute as @s[scores={assist.dialog.trigger=11}] run function assist:dialog/setting.diff
execute as @s[scores={assist.dialog.trigger=12}] run execute store success score @s assist.dialog.keep unless score @s assist.dialog.keep matches 1
execute as @s[scores={assist.dialog.trigger=13}] run execute store success score @s assist.dialog.nreg unless score @s assist.dialog.nreg matches 1
execute as @s[scores={assist.dialog.trigger=14}] run execute store success score @s assist.dialog.imrs unless score @s assist.dialog.imrs matches 1
execute as @s[scores={assist.dialog.trigger=15}] run execute store success score @s assist.dialog.pvp unless score @s assist.dialog.pvp matches 1
execute as @s[scores={assist.dialog.trigger=16}] run execute store success score @s assist.dialog.lbar unless score @s assist.dialog.lbar matches 1
execute as @s[scores={assist.dialog.trigger=17}] run function assist:dialog/setting.deaths
execute as @s[scores={assist.dialog.trigger=18}] run function assist:dialog/setting.health
execute as @s[scores={assist.dialog.trigger=11..18}] run function assist:dialog/setting.option
execute as @s[scores={assist.dialog.trigger=11..18}] run function assist:dialog/setting.dialog with storage assist:dialog setting

execute as @s[scores={assist.dialog.trigger=20}] run playsound assist:music.lau_wu music @s ~ ~ ~

scoreboard players reset @s assist.dialog.trigger
scoreboard players enable @s assist.dialog.trigger
