# ============================================================
# ゲーム開始 (管理者用 / op権限での実行を前提)
#   /function oni_knights:admin/start
# ============================================================

# --- 二重開始の防止 ---
execute if score #game ok_state matches 1 run return run function oni_knights:internal/err_running

# --- 参加人数チェック(2人未満は開始をブロック) ---
execute store result score #players ok_var if entity @a
execute if score #players ok_var matches ..1 run return run function oni_knights:internal/err_players

# --- モードごとに必須の拠点をチェック(未登録なら開始をブロック) ---
# simple: 待機エリアが必須
execute if score #game ok_game_mode matches 0 unless entity @e[type=armor_stand,tag=ok_wait,limit=1] run return run function oni_knights:internal/err_waiting_area
# keidoro: 捕縛所が必須
execute if score #game ok_game_mode matches 2 unless entity @e[type=armor_stand,tag=ok_jail,limit=1] run return run function oni_knights:internal/err_jail

# --- 警告(補助機能のため開始はブロックしない) ---
execute unless data storage oni_knights:team_areas drill_sergeant[0] run function oni_knights:internal/warn_area_ds
execute unless data storage oni_knights:team_areas deserter[0] run function oni_knights:internal/warn_area_de
execute unless entity @e[type=armor_stand,tag=ok_lobby,limit=1] run function oni_knights:internal/warn_lobby

# --- 前回の残留状態をクリーンアップ ---
execute as @a[tag=ok_frozen] run function oni_knights:internal/freeze_remove
tag @a remove ok_frozen
tag @a remove ok_jailed
tag @a remove ok_out
tag @a remove ok_invuln
scoreboard players reset @a ok_invuln
effect clear @a
clear @a
gamemode survival @a

# 攻撃で捕獲判定を行うため PvP を有効化
gamerule pvp true

# --- チームの確定 ---
# チーム設定エリアに一度も入らなかったプレイヤー(および前回の模範兵)は
# 脱走兵チームをデフォルト所属とする
team join deserter @a[team=!drill_sergeant]
# 鬼教官が1人もいなければランダムに1〜2人選出する
execute unless entity @a[team=drill_sergeant] run function oni_knights:internal/pick_sergeants
# 脱走兵が1人もいない場合は開始できない
execute unless entity @a[team=deserter] run return run function oni_knights:internal/err_no_deserter

# --- 制限時間の確定(異常値は既定値300秒へフォールバック) ---
execute unless score #game ok_time_limit = #game ok_time_limit run scoreboard players set #game ok_time_limit 300
execute if score #game ok_time_limit matches ..0 run scoreboard players set #game ok_time_limit 300
scoreboard players operation #game ok_time_left = #game ok_time_limit

# --- 装備と能力の付与 ---
execute as @a[team=drill_sergeant] run function oni_knights:internal/kit_drill_sergeant
execute as @a[team=deserter] run function oni_knights:internal/kit_deserter

# --- 開始時の脱走兵総数を記録(無力化済み人数の算出に使用) ---
execute store result score #start_total ok_var if entity @a[team=deserter]

# --- 進行状態の初期化 ---
scoreboard players set #game ok_timer 0
scoreboard players set #game ok_neutral 0
scoreboard players set #game ok_state 1
function oni_knights:internal/count
function oni_knights:internal/update_mode_name

# --- ボスバーの準備 ---
execute store result bossbar oni_knights:main max run scoreboard players get #game ok_time_limit
execute store result bossbar oni_knights:main value run scoreboard players get #game ok_time_left
bossbar set oni_knights:main players @a
bossbar set oni_knights:main visible true
function oni_knights:internal/bossbar

# --- 開始アナウンス ---
function oni_knights:internal/announce_start
