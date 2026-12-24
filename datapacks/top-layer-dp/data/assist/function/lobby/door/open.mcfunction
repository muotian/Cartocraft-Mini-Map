#> assist:lobby/door/open

data modify storage assist:lobby door set from entity @s data
function assist:schedule/appoint {uuid_source:"storage assist:lobby door.this",command:"execute on passengers as @s[tag=assist.lobby.door.hitbox] run function assist:lobby/door/scale_3",delay:5}
function assist:schedule/appoint {uuid_source:"storage assist:lobby door.this",command:"execute on passengers as @s[tag=assist.lobby.door.hitbox] run function assist:lobby/door/scale_2",delay:10}
function assist:schedule/appoint {uuid_source:"storage assist:lobby door.this",command:"execute on passengers as @s[tag=assist.lobby.door.hitbox] run function assist:lobby/door/scale_1",delay:15}
function assist:schedule/appoint {uuid_source:"storage assist:lobby door.this",command:"function assist:lobby/door/opened",delay:20}
function assist:schedule/appoint {uuid_source:"storage assist:lobby door.this",command:"function assist:lobby/door/close",delay:120}
function assist:schedule/appoint {uuid_source:"storage assist:lobby door.this",command:"execute on passengers as @s[tag=assist.lobby.door.hitbox] run function assist:lobby/door/scale_1",delay:125}
function assist:schedule/appoint {uuid_source:"storage assist:lobby door.this",command:"execute on passengers as @s[tag=assist.lobby.door.hitbox] run function assist:lobby/door/scale_2",delay:130}
function assist:schedule/appoint {uuid_source:"storage assist:lobby door.this",command:"execute on passengers as @s[tag=assist.lobby.door.hitbox] run function assist:lobby/door/scale_3",delay:135}
function assist:schedule/appoint {uuid_source:"storage assist:lobby door.this",command:"function assist:lobby/door/closed",delay:140}
function assist:schedule/appoint_multiple {uuid_sources:"storage assist:lobby door.neighbors[]",command:"execute as @s[tag=!assist.lobby.door.ignore] run function assist:lobby/door/open",delay:4}

tag @s add assist.lobby.door.ignore
data merge entity @s {transformation:{scale:[0.0f,0.0f,0.0f],translation:[0.0f,0.5f,0.0f]}}
execute on passengers run data merge entity @s[tag=assist.button] {response:0b}
playsound minecraft:block.barrel.open block @a ~ ~ ~ 0.5 0.75
