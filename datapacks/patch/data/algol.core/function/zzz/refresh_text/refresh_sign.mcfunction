execute store result score #glowing al.zzz run data get block ~ ~ ~ front_text.has_glowing_text
execute if score #glowing al.zzz matches 0 run data modify block ~ ~ ~ front_text.has_glowing_text set value 1b
execute if score #glowing al.zzz matches 0 run return run data modify block ~ ~ ~ front_text.has_glowing_text set value 0b
data modify block ~ ~ ~ front_text.has_glowing_text set value 0b
data modify block ~ ~ ~ front_text.has_glowing_text set value 1b
