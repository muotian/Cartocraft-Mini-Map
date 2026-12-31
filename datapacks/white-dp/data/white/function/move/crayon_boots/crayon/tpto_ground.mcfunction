
# limit
execute if predicate {condition:"entity_properties",entity:"this",predicate:{location:{position:{y:{max:-64}}}}} run kill @e[tag=summon,type=block_display,limit=1]
execute if predicate {condition:"entity_properties",entity:"this",predicate:{location:{position:{y:{max:-64}}}}} run return run kill @s

# down
execute if block ~ ~-1 ~ #white:transparent positioned ~ ~-1 ~ run return run function white:move/crayon_boots/crayon/tpto_ground

# result
tp @e[tag=summon,type=block_display,limit=1] ~ ~ ~
kill @s