
# if block == void:
execute store success score #temp white.main unless block ~ ~-1 ~ #white:empty
execute if score #temp white.main matches 0 run return 1

# if block == solid:
execute unless block ~ ~-1 ~ #white:transparent run return fail

# else:
execute if block ~ ~-1 ~ #white:transparent positioned ~ ~-1 ~ run return run function white:sys/is_void_beneath