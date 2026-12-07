#> assist:schedule/check

data modify storage assist:schedule args set value {gametime:0}

execute store result storage assist:schedule args.gametime int 1 run time query gametime

execute if data storage assist:schedule events[0] run function assist:schedule/check.macro with storage assist:schedule args
