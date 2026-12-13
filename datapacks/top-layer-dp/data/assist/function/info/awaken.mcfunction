#> assist:info/awaken

playsound minecraft:item.book.page_turn block @a ~ ~ ~ 2 1
playsound item.firecharge.use block @a ~ ~ ~ 0.1 1
execute on passengers run function assist:info/awaken.text
