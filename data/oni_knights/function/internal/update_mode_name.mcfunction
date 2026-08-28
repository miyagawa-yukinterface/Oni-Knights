# 現在のゲームモードに対応する表示名を storage へ保存する
execute if score #game ok_game_mode matches 0 run data modify storage oni_knights:runtime mode_name set value "単純鬼ごっこ"
execute if score #game ok_game_mode matches 1 run data modify storage oni_knights:runtime mode_name set value "増え鬼"
execute if score #game ok_game_mode matches 2 run data modify storage oni_knights:runtime mode_name set value "ケイドロ"
execute if score #game ok_game_mode matches 3 run data modify storage oni_knights:runtime mode_name set value "氷鬼"
