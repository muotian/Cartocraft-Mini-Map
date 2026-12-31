
# true damage (bypasses armor / resistance / enchantments / cooldown), credited to the last attacker
execute on attacker run tag @s add white.extra_dmg.atker
execute unless entity @e[tag=white.extra_dmg.atker,distance=..128,limit=1] run return run damage @s 2048 white:system

damage @s 2048 white:system by @e[tag=white.extra_dmg.atker,distance=..128,limit=1]
tag @e[tag=white.extra_dmg.atker] remove white.extra_dmg.atker
