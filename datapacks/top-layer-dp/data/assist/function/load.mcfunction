#> assist:load

scoreboard objectives add assist.dummy dummy
scoreboard objectives add assist.leave_game minecraft.custom:minecraft.leave_game
scoreboard objectives add assist.death_count deathCount {translate:"stat.minecraft.deaths"}
scoreboard objectives add assist.health health {translate:"assist.text.health",fallback:"HP"}
scoreboard objectives modify assist.health rendertype hearts

# button
scoreboard objectives add assist.button.looked_at dummy

# info
scoreboard objectives add assist.info.awake dummy

data modify storage assist:info colors set value [\
  { area:  0, color: "monument" },\
  { area:  1, color: "white" },\
  { area:  2, color: "orange" },\
  { area:  3, color: "magenta" },\
  { area:  4, color: "light_blue" },\
  { area:  5, color: "yellow" },\
  { area:  6, color: "lime" },\
  { area:  7, color: "pink" },\
  { area:  8, color: "gray" },\
  { area:  9, color: "light_gray" },\
  { area: 10, color: "cyan" },\
  { area: 11, color: "purple" },\
  { area: 12, color: "blue" },\
  { area: 13, color: "brown" },\
  { area: 14, color: "green" },\
  { area: 15, color: "red" },\
  { area: 16, color: "black" }\
]

data modify storage assist:info descs set value [\
  { area:  0, text: { translate: "cc_mini.monument.level_info" } },\
  { area:  1, text: { translate: "cc_mini.white.level_info" } },\
  { area:  2, text: { translate: "cc_mini.orange.level_info" } },\
  { area:  3, text: { translate: "cc_mini.magenta.level_info" } },\
  { area:  4, text: { translate: "cc_mini.light_blue.level_info" } },\
  { area:  5, text: { translate: "cc_mini.yellow.level_info" } },\
  { area:  6, text: { translate: "cc_mini.lime.level_info" } },\
  { area:  7, text: { translate: "cc_mini.pink.level_info" } },\
  { area:  8, text: { translate: "cc_mini.gray.level_info" } },\
  { area:  9, text: { translate: "cc_mini.light_gray.level_info" } },\
  { area: 10, text: { translate: "cc_mini.cyan.level_info" } },\
  { area: 11, text: { translate: "cc_mini.purple.level_info" } },\
  { area: 12, text: { translate: "cc_mini.blue.level_info" } },\
  { area: 13, text: { translate: "cc_mini.brown.level_info" } },\
  { area: 14, text: { translate: "cc_mini.green.level_info" } },\
  { area: 15, text: { translate: "cc_mini.red.level_info" } },\
  { area: 16, text: { translate: "cc_mini.black.level_info" } }\
]

data modify storage assist:info notes set value [\
  { area:  0, text: { translate: "cc_mini.monument.author_words" } },\
  { area:  1, text: { translate: "cc_mini.white.author_words" } },\
  { area:  2, text: { translate: "cc_mini.orange.author_words" } },\
  { area:  3, text: { translate: "cc_mini.magenta.author_words" } },\
  { area:  4, text: { translate: "cc_mini.light_blue.author_words", with: [ {text: "\uE000", font:"assist:image", hover_event: {action: "show_text", value: ":cringe:"} } ], extra: ["\n\n", { translate: "cc_mini.light_blue.author_words.2" } ] } },\
  { area:  5, text: { translate: "cc_mini.yellow.author_words" } },\
  { area:  6, text: { translate: "cc_mini.lime.author_words" } },\
  { area:  7, text: { translate: "cc_mini.pink.author_words" } },\
  { area:  8, text: { translate: "cc_mini.gray.author_words" } },\
  { area:  9, text: { translate: "cc_mini.light_gray.author_words" } },\
  { area: 10, text: { translate: "cc_mini.cyan.author_words" } },\
  { area: 11, text: { translate: "cc_mini.purple.author_words" } },\
  { area: 12, text: { translate: "cc_mini.blue.author_words" } },\
  { area: 13, text: { translate: "cc_mini.brown.author_words" } },\
  { area: 14, text: { translate: "cc_mini.green.author_words" } },\
  { area: 15, text: { translate: "cc_mini.red.author_words" } },\
  { area: 16, text: { translate: "cc_mini.black.author_words" } }\
]

# booster
scoreboard objectives add assist.booster dummy
scoreboard objectives add assist.booster.id dummy
scoreboard objectives add assist.booster.due_time dummy
scoreboard objectives add assist.booster.reapply_time dummy
scoreboard objectives add assist.booster.animation dummy

scoreboard players set $duration assist.booster 100
scoreboard players set $cooldown assist.booster 120

data modify storage assist:booster config set value {duration:0,cooldown:0}
execute store result storage assist:booster config.duration int 1 run scoreboard players get $duration assist.booster
execute store result storage assist:booster config.cooldown int 1 run scoreboard players get $cooldown assist.booster

# jump pad
scoreboard objectives add assist.jump_pad dummy
scoreboard objectives add assist.jump_pad.vx dummy
scoreboard objectives add assist.jump_pad.vy dummy
scoreboard objectives add assist.jump_pad.vz dummy
scoreboard objectives add assist.jump_pad.animation dummy

# gateway
scoreboard objectives add assist.gateway dummy
scoreboard objectives add assist.gateway.id dummy
scoreboard objectives add assist.gateway.dest_id dummy
scoreboard objectives add assist.gateway.active dummy
scoreboard objectives add assist.gateway.awake dummy
scoreboard objectives add assist.gateway.timer dummy
scoreboard objectives add assist.gateway.dx dummy
scoreboard objectives add assist.gateway.dy dummy
scoreboard objectives add assist.gateway.dz dummy

team add assist.gateway.aqua
team modify assist.gateway.aqua color aqua
team add assist.gateway.gold
team modify assist.gateway.gold color gold
team add assist.gateway.light_purple
team modify assist.gateway.light_purple color light_purple

data modify storage assist:gateway colors set value [\
  { index:  0, color: "white" },\
  { index:  1, color: "orange" },\
  { index:  2, color: "magenta" },\
  { index:  3, color: "light_blue" },\
  { index:  4, color: "yellow" },\
  { index:  5, color: "lime" },\
  { index:  6, color: "pink" },\
  { index:  7, color: "gray" },\
  { index:  8, color: "light_gray" },\
  { index:  9, color: "cyan" },\
  { index: 10, color: "purple" },\
  { index: 11, color: "blue" },\
  { index: 12, color: "brown" },\
  { index: 13, color: "green" },\
  { index: 14, color: "red" },\
  { index: 15, color: "black" }\
]

# dialog
scoreboard objectives add assist.dialog.trigger trigger
scoreboard objectives add assist.dialog.diff dummy
scoreboard objectives add assist.dialog.keep dummy
scoreboard objectives add assist.dialog.nreg dummy
scoreboard objectives add assist.dialog.imrs dummy
scoreboard objectives add assist.dialog.pvp dummy
scoreboard objectives add assist.dialog.lbar dummy
scoreboard objectives add assist.dialog.deaths dummy
scoreboard objectives add assist.dialog.health dummy

execute unless score $system assist.dialog.deaths matches 0.. run scoreboard players set $system assist.dialog.deaths 0
execute unless score $system assist.dialog.health matches 0.. run scoreboard players set $system assist.dialog.health 0
