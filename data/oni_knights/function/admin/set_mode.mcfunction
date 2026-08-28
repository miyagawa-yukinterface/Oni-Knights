# ============================================================
# ゲームモードの切り替え (管理者用 / マクロ関数)
#   /function oni_knights:admin/set_mode {mode:0}
#     0 = simple    (単純鬼ごっこ)
#     1 = infection (増え鬼)
#     2 = keidoro   (ケイドロ)
#     3 = freeze    (氷鬼)
# ============================================================
$scoreboard players set #game ok_game_mode $(mode)

# 範囲外の値は simple(0) へフォールバック
execute unless score #game ok_game_mode matches 0..3 run scoreboard players set #game ok_game_mode 0
execute unless score #game ok_game_mode matches 0..3 run tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"不正なモード番号のため simple を使用します。","color":"yellow","bold":false}]

function oni_knights:internal/update_mode_name
function oni_knights:internal/announce_mode
