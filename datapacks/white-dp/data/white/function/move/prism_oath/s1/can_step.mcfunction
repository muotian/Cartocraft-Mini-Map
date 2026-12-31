
# room for the player (1.8 high) here and half a block ahead
execute unless block ~ ~ ~ #white:transparent run return fail
execute unless block ~ ~1 ~ #white:transparent run return fail
execute unless block ~ ~1.8 ~ #white:transparent run return fail
execute unless block ^ ^ ^0.5 #white:transparent run return fail
execute unless block ^ ^1 ^0.5 #white:transparent run return fail
execute unless block ^ ^1.8 ^0.5 #white:transparent run return fail
return 1
