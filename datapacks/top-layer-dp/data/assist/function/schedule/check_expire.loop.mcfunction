#> assist:schedule/check_expire

execute store result score $timestamp assist.dummy run data get storage assist:schedule events[0].timestamp
execute if score $timestamp assist.dummy >= $gametime assist.dummy run data modify storage assist:schedule events append from storage assist:schedule events[0]
data remove storage assist:schedule events[0]
scoreboard players remove $len assist.dummy 1
execute if score $len assist.dummy matches 1.. run function assist:schedule/check_expire.loop
