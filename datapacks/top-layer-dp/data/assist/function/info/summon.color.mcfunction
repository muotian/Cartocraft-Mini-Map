#> assist:info/summon.color

$execute align xyz run summon minecraft:interaction ~0.5 ~0.5 ~0.5 {Tags:["assist.info","assist.info.note","assist.info.new","assist.button"],data:{area:$(area),this:{uuid:""}},width:1f,height:0.5f,response:1b,Passengers:[\
  {id:"minecraft:text_display",Tags:["assist.info","assist.info.button","al.refresh"],\
    text:{translate:"assist.text.info.note",fallback:"Author's Notes",underlined:1b},\
    background:-2147483648,billboard:"vertical",brightness:{block:15,sky:15},interpolation_duration:5,transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.0f,1.0f,1.0f],translation:[0.0f,-0.375f,0.5f]}},\
  {id:"minecraft:interaction",Tags:["assist.info","assist.info.desc","assist.info.new","assist.button"],data:{area:$(area),this:{uuid:""}},width:1f,height:0.5f,response:1b,Passengers:[\
    {id:"minecraft:text_display",Tags:["assist.info","assist.info.button","al.refresh"],\
      text:{translate:"assist.text.info.desc",fallback:"Descriptions",underlined:1b},\
      background:-2147483648,billboard:"vertical",brightness:{block:15,sky:15},interpolation_duration:5,transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.0f,1.0f,1.0f],translation:[0.0f,-0.375f,0.5f]}},\
    {id:"minecraft:text_display",Tags:["assist.info","assist.info.credit","al.refresh"],\
      text:{translate:"assist.text.thing",fallback:":(",with:[{translate:"assist.text.info.credit",with:[{translate:"cc_mini.$(color).author"}]}]},\
      background:-2147483648,billboard:"vertical",brightness:{block:15,sky:15},interpolation_duration:5,transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.0f,1.0f,1.0f],translation:[0.0f,0.125f,0.5f]}},\
    {id:"minecraft:text_display",Tags:["assist.info","assist.info.name","al.refresh"],\
      text:{translate:"cc_mini.$(color).name"},\
      background:-2147483648,billboard:"vertical",brightness:{block:15,sky:15},interpolation_duration:5,transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.5f,1.5f,1.5f],translation:[0.0f,0.5f,0.5f]}},\
    {id:"minecraft:text_display",Tags:["assist.info","assist.info.area","al.refresh"],\
      text:{translate:"assist.text.area_$(color)"},\
      background:-2147483648,billboard:"vertical",brightness:{block:15,sky:15},interpolation_duration:5,transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.0f,1.0f,1.0f],translation:[0.0f,1.0f,0.5f]}},\
    {id:"minecraft:item_display",Tags:["assist.info","assist.info.wool"],\
      item:{id:"minecraft:$(color)_wool"},\
      billboard:"vertical",brightness:{block:15,sky:15},interpolation_duration:5,transformation:{left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.75f,0.75f,0.75f],translation:[0.0f,1.5f,0.0f]}}\
  ]}\
]}
