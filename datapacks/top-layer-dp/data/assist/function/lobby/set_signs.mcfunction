#> assist:lobby/set_signs

setblock -51 46 -405 minecraft:pale_oak_wall_sign[facing=south]
data modify block -51 46 -405 front_text set value {has_glowing_text:1b,color:"gray",messages:[\
  {text:"",click_event:{action:"show_dialog",dialog:"assist:main"}},\
  {translate:"assist.sign.lobby.bracket",fallback:"[Map Menu]",with:[{translate:"assist.sign.lobby.menu",color:"aqua",underlined:1b}]},\
  {translate:"assist.text.nothing",fallback:"[地圖選單]"},\
  {text:"",click_event:{action:"run_command",command:"playsound minecraft:ui.button.click ui @a ~ ~ ~ 1 1"}}]}
execute positioned -51 46 -405 run function assist:sign_refresher.summon

setblock -57 46 -405 minecraft:pale_oak_wall_sign[facing=south]
data modify block -57 46 -405 front_text set value {has_glowing_text:1b,color:"gray",messages:[\
  {text:"",click_event:{action:"run_command",command:"tellraw @a ['\\n',{translate:'assist.text.thing',color:'red',fallback:'Resource pack is not installed.\\n資源包未安裝。',with:[{translate:'assist.text.resource_pack_test',color:'white',with:[{translate:'assist.text.resource_pack_test.lang'}]}]}]"}},\
  {translate:"assist.sign.lobby.bracket",fallback:"[Resource Test]",with:[{translate:"assist.sign.lobby.resource_pack_test",color:"aqua",underlined:1b}]},\
  {translate:"assist.text.nothing",fallback:"[資源包測試]"},\
  {text:"",click_event:{action:"run_command",command:"playsound minecraft:ui.button.click ui @a ~ ~ ~ 1 1"}}]}
execute positioned -57 46 -405 run function assist:sign_refresher.summon

setblock -54 48 -405 minecraft:pale_oak_wall_sign[facing=south,waterlogged=false]
data modify block -54 48 -405 front_text set value {has_glowing_text:1b,color:"gray",messages:[\
  "",\
  {translate:"assist.sign.lobby.bracket",fallback:"[Credit Room]",with:[{translate:"assist.sign.lobby.credit_room",color:"aqua"}]},\
  {translate:"assist.text.nothing",fallback:"[製作人員房間]"},\
  ""]}
execute positioned -54 48 -405 run function assist:sign_refresher.summon

