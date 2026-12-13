#> assist:lobby/tp_back

advancement revoke @s only assist:lobby.tp_back

particle minecraft:portal ~ ~1 ~ 0 0 0 1 50
playsound minecraft:entity.player.teleport player @a ~ ~ ~ 1 1

tp @s ~ ~ ~-109

execute positioned ~ ~ ~-109 run particle minecraft:portal ~ ~1 ~ 0 0 0 1 50 force
execute positioned ~ ~ ~-109 run playsound minecraft:entity.player.teleport player @a ~ ~ ~ 1 1
