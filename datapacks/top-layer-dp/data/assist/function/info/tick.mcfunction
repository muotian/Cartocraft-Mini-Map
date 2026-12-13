#> assist:info/tick


execute store success score $this assist.info.awake if entity @a[distance=0..6]

execute if score $this assist.info.awake matches 0 unless score @s assist.info.awake matches 0 run function assist:info/sleep
execute if score $this assist.info.awake matches 1 unless score @s assist.info.awake matches 1 run function assist:info/awaken

scoreboard players operation @s assist.info.awake = $this assist.info.awake

execute if score @s assist.info.awake matches 1 run particle minecraft:flame ~ ~1 ~ 0.02 0.4 0.02 0 5 force
execute positioned ~ ~-0.4 ~ run function assist:info/circle

