# 脱走兵エリアリストを再帰的に1件ずつ処理する
execute if data storage oni_knights:runtime iter[0] run function oni_knights:internal/area_step_de with storage oni_knights:runtime iter[0]
data remove storage oni_knights:runtime iter[0]
execute if data storage oni_knights:runtime iter[0] run function oni_knights:internal/area_loop_de
