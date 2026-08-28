# 鬼教官側の勝利。モードごとに文言を変える
scoreboard players set #game ok_state 2
title @a title [{"text":"鬼教官側の勝利","color":"red","bold":true}]
execute if score #game ok_game_mode matches 0 run title @a subtitle [{"text":"全脱走兵を制圧","color":"gold"}]
execute if score #game ok_game_mode matches 1 run title @a subtitle [{"text":"全脱走兵、教化完了","color":"gold"}]
execute if score #game ok_game_mode matches 2 run title @a subtitle [{"text":"全脱走兵を収監","color":"gold"}]
execute if score #game ok_game_mode matches 3 run title @a subtitle [{"text":"全脱走兵を凍結制圧","color":"gold"}]
tellraw @a [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"鬼教官側の勝利!","color":"red","bold":false}]
execute if score #game ok_game_mode matches 0 run tellraw @a [{"text":"  結果: ","color":"gray"},{"text":"全脱走兵を制圧","color":"gold"}]
execute if score #game ok_game_mode matches 1 run tellraw @a [{"text":"  結果: ","color":"gray"},{"text":"全脱走兵、教化完了","color":"gold"}]
execute if score #game ok_game_mode matches 2 run tellraw @a [{"text":"  結果: ","color":"gray"},{"text":"全脱走兵を収監","color":"gold"}]
execute if score #game ok_game_mode matches 3 run tellraw @a [{"text":"  結果: ","color":"gray"},{"text":"全脱走兵を凍結制圧","color":"gold"}]
execute as @a at @s run playsound minecraft:entity.wither.spawn master @s ~ ~ ~ 0.7 1.2
function oni_knights:end
