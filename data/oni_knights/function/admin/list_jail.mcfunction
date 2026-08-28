# 登録済みの捕縛所一覧を表示
tellraw @s [{"text":"--- 捕縛所 (keidoro) ---","color":"gold","bold":true}]
execute unless data storage oni_knights:bases jail[0] run tellraw @s [{"text":"  (未登録)","color":"dark_gray"}]
data modify storage oni_knights:runtime iter2 set from storage oni_knights:bases jail
execute if data storage oni_knights:runtime iter2[0] run function oni_knights:internal/list_point_loop
