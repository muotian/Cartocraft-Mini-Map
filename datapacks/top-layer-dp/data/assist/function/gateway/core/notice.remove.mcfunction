#> assist:gateway/core/notice.remove

scoreboard players set $temp assist.gateway 0
$execute store success score $temp assist.gateway run kill @e[tag=assist.gateway.notice_$(notice),distance=0..5]
execute if score $temp assist.gateway matches 1 run playsound minecraft:block.chiseled_bookshelf.insert block @a ~ ~ ~ 1 1
