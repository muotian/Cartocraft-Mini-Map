#> assist:info/pressed

execute as @s[scores={assist.button.looked_at=0}] run return 0

$execute as @s[tag=assist.info.desc] run tellraw @a {translate:"assist.text.thing",fallback:":(",with:[{translate:"assist.text.info.desc_format",color:"#88FF88",with:[{nbt:"descs[{area:$(area)}].text",storage:"assist:info",interpret:1b,color:"white"}]}]}
$execute as @s[tag=assist.info.note] run tellraw @a {translate:"assist.text.thing",fallback:":(",with:[{translate:"assist.text.info.note_format",color:"#8888FF",with:[{nbt:"notes[{area:$(area)}].text",storage:"assist:info",interpret:1b,color:"white"}]}]}

execute on passengers run data modify entity @s[tag=assist.info.button] text merge value {color:"gold"}
data merge entity @s {response:0b}
scoreboard players reset @s assist.button.looked_at
tag @s add assist.button.ignore
function assist:schedule/appoint {uuid_source:"entity @s data.this",command:"tag @s remove assist.button.ignore",delay:20}

playsound minecraft:ui.button.click player @a ~ ~ ~ 1 1
