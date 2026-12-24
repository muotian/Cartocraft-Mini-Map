#> assist:credit/reset

kill @e[tag=assist.credit.text]

execute positioned -56.5 45.5 -407.0 run function assist:credit/summon_text {title:"assist.text.area_white",credit:"cc_mini.white.author",rotation:[180.0f,0.0f]}
execute positioned -57.5 45.5 -407.0 run function assist:credit/summon_text {title:"assist.text.area_orange",credit:"cc_mini.orange.author",rotation:[180.0f,0.0f]}

execute positioned -58.0 45.5 -407.5 run function assist:credit/summon_text {title:"assist.text.area_magenta",credit:"cc_mini.magenta.author",rotation:[-90.0f,0.0f]}
execute positioned -58.0 45.5 -408.5 run function assist:credit/summon_text {title:"assist.text.area_light_blue",credit:"cc_mini.light_blue.author",rotation:[-90.0f,0.0f]}
execute positioned -58.0 45.5 -409.5 run function assist:credit/summon_text {title:"assist.text.area_yellow",credit:"cc_mini.yellow.author",rotation:[-90.0f,0.0f]}

execute positioned -57.5 45.5 -410.0 run function assist:credit/summon_text {title:"assist.text.area_lime",credit:"cc_mini.lime.author",rotation:[0.0f,0.0f]}
execute positioned -56.5 45.5 -410.0 run function assist:credit/summon_text {title:"assist.text.area_pink",credit:"cc_mini.pink.author",rotation:[0.0f,0.0f]}
execute positioned -55.5 45.5 -410.0 run function assist:credit/summon_text {title:"assist.text.area_gray",credit:"cc_mini.gray.author",rotation:[0.0f,0.0f]}

execute positioned -54.5 45.5 -410.0 run function assist:credit/summon_text {title:"assist.text.monument",credit:"cc_mini.monument.author",rotation:[0.0f,0.0f]}
execute positioned -53.5 45.5 -410.0 run function assist:credit/summon_text {title:"assist.text.organizer",credit:"cc_mini.organizer",rotation:[0.0f,0.0f]}
execute positioned -52.5 45.5 -410.0 run function assist:credit/summon_text {title:"assist.text.map_merger",credit:"cc_mini.map_merger",rotation:[0.0f,0.0f]}

execute positioned -51.5 45.5 -410.0 run function assist:credit/summon_text {title:"assist.text.area_light_gray",credit:"cc_mini.light_gray.author",rotation:[0.0f,0.0f]}
execute positioned -50.5 45.5 -410.0 run function assist:credit/summon_text {title:"assist.text.area_cyan",credit:"cc_mini.cyan.author",rotation:[0.0f,0.0f]}
execute positioned -49.5 45.5 -410.0 run function assist:credit/summon_text {title:"assist.text.area_purple",credit:"cc_mini.purple.author",rotation:[0.0f,0.0f]}

execute positioned -49.0 45.5 -409.5 run function assist:credit/summon_text {title:"assist.text.area_blue",credit:"cc_mini.blue.author",rotation:[90.0f,0.0f]}
execute positioned -49.0 45.5 -408.5 run function assist:credit/summon_text {title:"assist.text.area_brown",credit:"cc_mini.brown.author",rotation:[90.0f,0.0f]}
execute positioned -49.0 45.5 -407.5 run function assist:credit/summon_text {title:"assist.text.area_green",credit:"cc_mini.green.author",rotation:[90.0f,0.0f]}

execute positioned -49.5 45.5 -407.0 run function assist:credit/summon_text {title:"assist.text.area_red",credit:"cc_mini.red.author",rotation:[180.0f,0.0f]}
execute positioned -50.5 45.5 -407.0 run function assist:credit/summon_text {title:"assist.text.area_black",credit:"cc_mini.black.author",rotation:[180.0f,0.0f]}

kill @e[tag=assist.credit.figure]

execute positioned -56.5 46.0 -406.5 run function assist:credit/get_profile {path:"profiles[{area:1}].author_a",rotation:[180.0f,0.0f]}
execute positioned -57.25 46.0 -406.5 run function assist:credit/get_profile {path:"profiles[{area:2}].author_a",rotation:[180.0f,0.0f]}
execute positioned -57.75 46.0 -406.5 run function assist:credit/get_profile {path:"profiles[{area:2}].author_b",rotation:[180.0f,0.0f]}

execute positioned -58.5 46.0 -407.25 run function assist:credit/get_profile {path:"profiles[{area:3}].author_a",rotation:[-90.0f,0.0f]}
execute positioned -58.5 46.0 -407.75 run function assist:credit/get_profile {path:"profiles[{area:3}].author_b",rotation:[-90.0f,0.0f]}
execute positioned -58.5 46.0 -408.5 run function assist:credit/get_profile {path:"profiles[{area:4}].author_a",rotation:[-90.0f,0.0f]}
execute positioned -58.5 46.0 -409.25 run function assist:credit/get_profile {path:"profiles[{area:5}].author_a",rotation:[-90.0f,0.0f]}
execute positioned -58.5 46.0 -409.75 run function assist:credit/get_profile {path:"profiles[{area:7}].author_a",rotation:[-90.0f,0.0f]}

execute positioned -57.75 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:6}].author_a",rotation:[0.0f,0.0f]}
execute positioned -57.25 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:6}].author_b",rotation:[0.0f,0.0f]}
execute positioned -56.75 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:7}].author_a",rotation:[0.0f,0.0f]}
execute positioned -56.25 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:7}].author_b",rotation:[0.0f,0.0f]}
execute positioned -55.75 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:8}].author_a",rotation:[0.0f,0.0f]}
execute positioned -55.25 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:8}].author_b",rotation:[0.0f,0.0f]}

execute positioned -54.5 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:0}].author_a",rotation:[0.0f,0.0f]}
execute positioned -53.5 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:5}].author_a",rotation:[0.0f,0.0f]}
execute positioned -52.5 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:0}].author_b",rotation:[0.0f,0.0f]}

execute positioned -51.5 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:9}].author_a",rotation:[0.0f,0.0f]}
execute positioned -50.5 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:10}].author_a",rotation:[0.0f,0.0f]}
execute positioned -49.75 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:11}].author_a",rotation:[0.0f,0.0f]}
execute positioned -49.25 46.0 -410.5 run function assist:credit/get_profile {path:"profiles[{area:11}].author_b",rotation:[0.0f,0.0f]}

execute positioned -48.5 46.0 -409.5 run function assist:credit/get_profile {path:"profiles[{area:12}].author_a",rotation:[90.0f,0.0f]}
execute positioned -48.5 46.0 -408.5 run function assist:credit/get_profile {path:"profiles[{area:13}].author_a",rotation:[90.0f,0.0f]}
execute positioned -48.5 46.0 -407.75 run function assist:credit/get_profile {path:"profiles[{area:14}].author_a",rotation:[90.0f,0.0f]}
execute positioned -48.5 46.0 -407.25 run function assist:credit/get_profile {path:"profiles[{area:14}].author_b",rotation:[90.0f,0.0f]}

execute positioned -49.5 46.0 -406.5 run function assist:credit/get_profile {path:"profiles[{area:15}].author_a",rotation:[180.0f,0.0f]}
execute positioned -50.25 46.0 -406.5 run function assist:credit/get_profile {path:"profiles[{area:16}].author_a",rotation:[180.0f,0.0f]}
execute positioned -50.75 46.0 -406.5 run function assist:credit/get_profile {path:"profiles[{area:16}].author_b",rotation:[180.0f,0.0f]}

#execute positioned -53.5 47.5 -410.5 run function assist:credit/get_profile {path:"profiles[{area:5}].author_a",rotation:[0.0f,0.0f]}
