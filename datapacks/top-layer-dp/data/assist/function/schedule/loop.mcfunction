#> assist:schedule/loop

data modify storage assist:schedule args set from storage assist:schedule queue[0]

function assist:schedule/execute with storage assist:schedule args

data remove storage assist:schedule queue[0]
scoreboard players remove $len assist.dummy 1
execute if score $len assist.dummy matches 1.. run function assist:schedule/loop
