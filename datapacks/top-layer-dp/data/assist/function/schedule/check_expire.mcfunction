#> assist:schedule/check_expire

execute store result score $gametime assist.dummy run time query gametime
execute store result score $len assist.dummy run data get storage assist:schedule events
function assist:schedule/check_expire.loop
