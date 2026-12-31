
# same as a melee hit : attack damage + oath * 1
scoreboard players operation #damage white.main = @s white.move.prism_oath.count
scoreboard players operation #damage white.main *= #100 white.main
scoreboard players operation #damage white.main += #attack_damage white.main
execute store result storage white:temp dmg.value double 0.01 run scoreboard players get #damage white.main

function white:move/prism_oath/s1/damage with storage white:temp dmg
function white:move/prism_oath/s1/victim

tag @s remove white.victim
