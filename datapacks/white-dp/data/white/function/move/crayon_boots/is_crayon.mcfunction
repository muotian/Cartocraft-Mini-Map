
execute if function white:sys/is_void_beneath run return 1
execute positioned ~ -64 ~ if entity @e[tag=white.move.crayon_boots.crayon,type=block_display,dx=0,dy=400,dz=0,limit=1] run return 1
return fail