#> assist:lobby/adventure.on

tag @s add assist.lobby.adventure
gamemode adventure
tellraw @s {translate:"commands.gamemode.success.other",with:[{selector:"@s"},{translate:"gameMode.adventure"}]}
