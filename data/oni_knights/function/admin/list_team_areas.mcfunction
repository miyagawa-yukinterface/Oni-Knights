# 登録済みのチーム設定エリア一覧を表示
tellraw @s [{"text":"--- チーム設定エリア ---","color":"gold","bold":true}]

tellraw @s [{"text":"[鬼教官]","color":"red","bold":true}]
execute unless data storage oni_knights:team_areas drill_sergeant[0] run tellraw @s [{"text":"  (未登録)","color":"dark_gray"}]
data modify storage oni_knights:runtime iter2 set from storage oni_knights:team_areas drill_sergeant
execute if data storage oni_knights:runtime iter2[0] run function oni_knights:internal/list_area_loop

tellraw @s [{"text":"[脱走兵]","color":"green","bold":true}]
execute unless data storage oni_knights:team_areas deserter[0] run tellraw @s [{"text":"  (未登録)","color":"dark_gray"}]
data modify storage oni_knights:runtime iter2 set from storage oni_knights:team_areas deserter
execute if data storage oni_knights:runtime iter2[0] run function oni_knights:internal/list_area_loop
