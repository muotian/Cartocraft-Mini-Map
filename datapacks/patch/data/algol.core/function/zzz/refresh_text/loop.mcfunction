schedule function algol.core:zzz/refresh_text/loop 2s replace
execute as @e[tag=al.refresh,type=text_display] run function algol.core:zzz/refresh_text/refresh
execute as @e[tag=al.refresh,type=marker] at @s run function algol.core:zzz/refresh_text/refresh_sign
