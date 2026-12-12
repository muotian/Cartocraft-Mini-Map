#> assist:info/summon

$data modify storage assist:info args set from storage assist:info colors[{area:$(area)}]

function assist:info/summon.color with storage assist:info args

execute as @e[type=minecraft:interaction,tag=assist.info.new] run function assist:info/init
