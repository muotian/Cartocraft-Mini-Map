#> assist:schedule/appoint

execute store result score $target_time assist.dummy run time query gametime
$scoreboard players add $target_time assist.dummy $(delay)

$data modify storage assist:schedule new_event set value {timestamp:0,uuid:"",command:"$(command)"}
execute store result storage assist:schedule new_event.timestamp int 1 run scoreboard players get $target_time assist.dummy
$data modify storage assist:schedule new_event.uuid set from $(uuid_source).uuid
data modify storage assist:schedule events append from storage assist:schedule new_event
$schedule function assist:schedule/check $(delay)t append
