#> assist:schedule/appoint_multiple

execute store result score $target_time assist.dummy run time query gametime
$scoreboard players add $target_time assist.dummy $(delay)

data modify storage assist:schedule new_events set value []
$data modify storage assist:schedule new_events append from $(uuid_sources)
$data modify storage assist:schedule new_events[] merge value {timestamp:0,command:"$(command)"}
execute store result storage assist:schedule new_events[].timestamp int 1 run scoreboard players get $target_time assist.dummy
data modify storage assist:schedule events append from storage assist:schedule new_events[]
$schedule function assist:schedule/check $(delay)t append
