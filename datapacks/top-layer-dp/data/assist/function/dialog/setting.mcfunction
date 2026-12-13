#> assist:dialog/setting

data modify storage assist:dialog setting set value {}

execute as @s[scores={assist.dialog.diff=0}] run data modify storage assist:dialog setting merge value {difficulty:{translate:"options.difficulty.peaceful",color:"red"},difficulty_tooltip:{translate:"options.difficulty.peaceful.info"}}
execute as @s[scores={assist.dialog.diff=1}] run data modify storage assist:dialog setting merge value {difficulty:{translate:"options.difficulty.easy"},difficulty_tooltip:{translate:"options.difficulty.easy.info"}}
execute as @s[scores={assist.dialog.diff=2}] run data modify storage assist:dialog setting merge value {difficulty:{translate:"options.difficulty.normal"},difficulty_tooltip:{translate:"options.difficulty.normal.info"}}
execute as @s[scores={assist.dialog.diff=3}] run data modify storage assist:dialog setting merge value {difficulty:{translate:"options.difficulty.hard"},difficulty_tooltip:{translate:"options.difficulty.hard.info"}}

execute as @s[scores={assist.dialog.keep=0}] run data modify storage assist:dialog setting merge value {keep_inventory:{translate:"options.off"}}
execute as @s[scores={assist.dialog.keep=1}] run data modify storage assist:dialog setting merge value {keep_inventory:{translate:"options.on"}}

execute as @s[scores={assist.dialog.nreg=0}] run data modify storage assist:dialog setting merge value {natural_health_regeneration:{translate:"options.off"}}
execute as @s[scores={assist.dialog.nreg=1}] run data modify storage assist:dialog setting merge value {natural_health_regeneration:{translate:"options.on"}}

execute as @s[scores={assist.dialog.imrs=0}] run data modify storage assist:dialog setting merge value {immediate_respawn:{translate:"options.off"}}
execute as @s[scores={assist.dialog.imrs=1}] run data modify storage assist:dialog setting merge value {immediate_respawn:{translate:"options.on"}}

execute as @s[scores={assist.dialog.pvp=0}] run data modify storage assist:dialog setting merge value {pvp:{translate:"options.off"}}
execute as @s[scores={assist.dialog.pvp=1}] run data modify storage assist:dialog setting merge value {pvp:{translate:"options.on"}}

execute as @s[scores={assist.dialog.lbar=0}] run data modify storage assist:dialog setting merge value {locator_bar:{translate:"options.off"}}
execute as @s[scores={assist.dialog.lbar=1}] run data modify storage assist:dialog setting merge value {locator_bar:{translate:"options.on"}}

execute as @s[scores={assist.dialog.deaths=0}] run data modify storage assist:dialog setting merge value {deaths:{translate:"assist.text.setting.none"}}
execute as @s[scores={assist.dialog.deaths=1}] run data modify storage assist:dialog setting merge value {deaths:{translate:"assist.text.setting.sidebar"}}
execute as @s[scores={assist.dialog.deaths=2}] run data modify storage assist:dialog setting merge value {deaths:{translate:"assist.text.setting.list"}}
execute as @s[scores={assist.dialog.deaths=3}] run data modify storage assist:dialog setting merge value {deaths:{translate:"assist.text.setting.below_name"}}

execute as @s[scores={assist.dialog.health=0}] run data modify storage assist:dialog setting merge value {health:{translate:"assist.text.setting.none"}}
execute as @s[scores={assist.dialog.health=1}] run data modify storage assist:dialog setting merge value {health:{translate:"assist.text.setting.sidebar"}}
execute as @s[scores={assist.dialog.health=2}] run data modify storage assist:dialog setting merge value {health:{translate:"assist.text.setting.list"}}
execute as @s[scores={assist.dialog.health=3}] run data modify storage assist:dialog setting merge value {health:{translate:"assist.text.setting.below_name"}}

function assist:dialog/setting.dialog with storage assist:dialog setting
