#> assist:button/rc

tag @s add assist.button.pressor

execute store result score $gametime assist.dummy run time query gametime
execute as @e[type=minecraft:interaction,tag=assist.button] if function assist:button/rc.check at @s run function assist:button/pressed

tag @s remove assist.button.pressor
advancement revoke @s only assist:button.rc
