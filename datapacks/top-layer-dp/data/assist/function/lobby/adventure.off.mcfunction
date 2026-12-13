#> assist:lobby/adventure.off

tag @s remove assist.lobby.adventure
execute as @s[gamemode=!adventure] run return 0
gamemode survival
tellraw @s {translate:"commands.gamemode.success.other",with:[{selector:"@s"},{translate:"gameMode.survival"}]}
