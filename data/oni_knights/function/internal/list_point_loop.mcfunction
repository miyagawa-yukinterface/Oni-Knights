# 座標リストを1件ずつチャットへ出力する(再帰)
execute if data storage oni_knights:runtime iter2[0] run function oni_knights:internal/list_point_step with storage oni_knights:runtime iter2[0]
data remove storage oni_knights:runtime iter2[0]
execute if data storage oni_knights:runtime iter2[0] run function oni_knights:internal/list_point_loop
