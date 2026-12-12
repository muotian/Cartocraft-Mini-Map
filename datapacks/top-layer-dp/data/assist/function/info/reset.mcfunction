#> assist:info/reset

$execute unless entity @s[type=minecraft:interaction,tag=assist.info.note] as @e[type=minecraft:interaction,tag=assist.info.note] if data entity @s data{area:$(area)} at @s run return run function assist:info/reset {area:$(area)}

function assist:info/remove.cascade
$function assist:info/summon {area:$(area)}
