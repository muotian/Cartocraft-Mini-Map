#> assist:sign_refresher.summon

execute align xyz positioned ~0.5 ~0.5 ~0.5 unless entity @e[type=marker,tag=al.refresh,distance=0..0.5] if block ~ ~ ~ #all_signs run return run summon minecraft:marker ~ ~ ~ {Tags:["al.refresh"]}
return fail
