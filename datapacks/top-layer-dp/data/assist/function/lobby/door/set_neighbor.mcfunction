#> assist:lobby/door/set_neighbor

data modify entity @s data.neighbors append from storage assist:lobby door.this
data modify storage assist:lobby door.neighbors append from entity @s data.this
