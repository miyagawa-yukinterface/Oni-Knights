# 脱走兵チームへ加入(既存チームは上書きされる)
team join deserter @s
title @s actionbar [{"text":"脱走兵","color":"green","bold":true},{"text":" チームに参加しました","color":"white","bold":false}]
execute at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 1 1.0
