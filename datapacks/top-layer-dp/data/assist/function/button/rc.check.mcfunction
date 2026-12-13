#> assist:button/rc.check

execute store result score $timestamp assist.dummy run data get entity @s interaction.timestamp

execute unless score $timestamp assist.dummy = $gametime assist.dummy run return fail
execute on target unless entity @s[tag=assist.button.pressor] run return fail
return 1
