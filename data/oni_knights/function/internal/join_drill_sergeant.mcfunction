# 鬼教官チームへ加入(既存チームは上書きされる)
team join drill_sergeant @s
title @s actionbar [{"text":"鬼教官","color":"red","bold":true},{"text":" チームに参加しました","color":"white","bold":false}]
execute at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1 1.4
