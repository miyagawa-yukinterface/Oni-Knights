# ============================================================
# 制限時間の設定 (管理者用 / マクロ関数)
#   /function oni_knights:admin/set_time {sec:300}
#   ※ ゲーム開始前に実行すること
# ============================================================
$scoreboard players set #game ok_time_limit $(sec)

# 異常値(0以下)は既定値300秒へフォールバック
execute if score #game ok_time_limit matches ..0 run scoreboard players set #game ok_time_limit 300
execute if score #game ok_time_limit matches ..0 run tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"不正な値のため既定値(300秒)を使用します。","color":"yellow","bold":false}]

tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"制限時間を ","color":"white","bold":false},{"score":{"name":"#game","objective":"ok_time_limit"},"color":"gold"},{"text":" 秒に設定しました。","color":"white"}]
