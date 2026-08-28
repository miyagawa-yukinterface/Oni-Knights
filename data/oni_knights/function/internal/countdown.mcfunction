# 残り10秒以下の演出
title @a actionbar [{"text":"残り ","color":"gold"},{"score":{"name":"#game","objective":"ok_time_left"},"color":"red","bold":true},{"text":" 秒","color":"gold","bold":false}]
execute as @a at @s run playsound minecraft:block.note_block.hat player @s ~ ~ ~ 1 2
