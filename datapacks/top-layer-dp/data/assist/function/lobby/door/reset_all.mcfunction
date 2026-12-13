#> assist:lobby/door/reset_all

kill @e[tag=assist.lobby.door]

fill -55 45 -406 -53 47 -406 minecraft:air

execute positioned -55 45 -406 run function assist:lobby/door/summon_unit
execute positioned -54 45 -406 run function assist:lobby/door/summon_unit
execute positioned -53 45 -406 run function assist:lobby/door/summon_unit
execute positioned -55 46 -406 run function assist:lobby/door/summon_unit
execute positioned -54 46 -406 run function assist:lobby/door/summon_unit
execute positioned -53 46 -406 run function assist:lobby/door/summon_unit
execute positioned -55 47 -406 run function assist:lobby/door/summon_unit
execute positioned -54 47 -406 run function assist:lobby/door/summon_unit
execute positioned -53 47 -406 run function assist:lobby/door/summon_unit
