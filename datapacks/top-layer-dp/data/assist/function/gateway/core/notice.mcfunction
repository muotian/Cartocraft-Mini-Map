#> assist:gateway/core/notice

$data merge entity @s {Tags:["assist.gateway","assist.gateway.notice","assist.gateway.notice_$(notice)"],brightness:{block:15,sky:15},alignment:"center",billboard:"fixed",background:-2130706433,text:{translate:"assist.text.gateway.notice_$(notice)",color:"black",fallback:"$(fallback)",with:$(with)}}
rotate @s ~180 ~

playsound minecraft:item.book.page_turn block @a ~ ~ ~ 2 1
playsound item.firecharge.use block @a ~ ~ ~ 0.1 1
