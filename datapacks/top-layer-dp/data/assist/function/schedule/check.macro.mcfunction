#> assist:schedule/check.macro

data modify storage assist:schedule queue set value []
$data modify storage assist:schedule queue append from storage assist:schedule events[{timestamp:$(gametime)}]
execute store result score $len assist.dummy run data get storage assist:schedule queue

execute if score $len assist.dummy matches 0 run return fail

$data remove storage assist:schedule events[{timestamp:$(gametime)}]
function assist:schedule/loop
