# ============================================================
# 捕獲イベントの親関数(モード分岐)
#  advancement oni_knights:catch の報酬関数として呼ばれる。
#  実行者 @s = 「鬼教官/模範兵から通常攻撃のダメージを受けた
#  プレイヤー」= 捕獲された側。
# ============================================================

# 次回も検知できるよう、まず進捗を取り消す
advancement revoke @s only oni_knights:catch

# ゲーム進行中でなければ何もしない
execute unless score #game ok_state matches 1 run return 0

# 捕獲対象は脱走兵のみ
execute unless entity @s[team=deserter] run return 0

# 無敵時間中(スポーン直後・救出直後)は捕獲されない
execute if entity @s[tag=ok_invuln] run return 0

# すでに無力化済み(脱落/捕縛/凍結)なら再カウントしない
execute if entity @s[tag=ok_out] run return 0
execute if entity @s[tag=ok_jailed] run return 0
execute if entity @s[tag=ok_frozen] run return 0

# --- モードごとの処理へ分岐 ---
execute if score #game ok_game_mode matches 0 run function oni_knights:catch_simple
execute if score #game ok_game_mode matches 1 run function oni_knights:catch_infection
execute if score #game ok_game_mode matches 2 run function oni_knights:catch_keidoro
execute if score #game ok_game_mode matches 3 run function oni_knights:catch_freeze

# 捕獲後は即座に人数を再集計しておく
function oni_knights:internal/count
