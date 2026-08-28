# 1秒経過時の処理
scoreboard players set #game ok_timer 0
scoreboard players remove #game ok_time_left 1
execute if score #game ok_time_left matches ..0 run scoreboard players set #game ok_time_left 0

# 残り10秒以下はカウントダウン音とタイトル表示
execute if score #game ok_time_left matches 1..10 run function oni_knights:internal/countdown

# 凍結中プレイヤーの効果が切れないよう定期的に再付与
execute if score #game ok_game_mode matches 3 as @a[tag=ok_frozen] at @s run effect give @s minecraft:glowing 3 0 true
