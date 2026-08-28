# ============================================================
# Oni Knights : 初期化 (データパック読み込み時に自動実行)
# ============================================================

# ---- スコアボード目的の作成 ----------------------------------
# ゲームモード (0=simple / 1=infection / 2=keidoro / 3=freeze)
scoreboard objectives add ok_game_mode dummy {"text":"モード"}
# 制限時間の設定値(秒)
scoreboard objectives add ok_time_limit dummy {"text":"制限時間"}
# 残り時間(秒)
scoreboard objectives add ok_time_left dummy {"text":"残り時間"}
# ゲーム進行状態 (0=ロビー / 1=進行中)
scoreboard objectives add ok_state dummy {"text":"進行状態"}
# 各チームの人数
scoreboard objectives add ok_sergeants dummy {"text":"鬼教官"}
scoreboard objectives add ok_exemplary dummy {"text":"模範兵"}
scoreboard objectives add ok_deserters dummy {"text":"脱走兵"}
# 無力化済み人数
scoreboard objectives add ok_neutral dummy {"text":"無力化済み"}
# 内部計算用の一時領域
scoreboard objectives add ok_var dummy {"text":"内部変数"}
# 1秒カウント用のtick蓄積
scoreboard objectives add ok_timer dummy {"text":"tick蓄積"}
# 各プレイヤーの無敵時間(tick)
scoreboard objectives add ok_invuln dummy {"text":"無敵時間"}

# ---- 既定値の初期化 -----------------------------------------
# ゲームモードは未設定なら simple(0)
execute unless score #game ok_game_mode = #game ok_game_mode run scoreboard players set #game ok_game_mode 0
# 制限時間は未設定なら既定値300秒
execute unless score #game ok_time_limit = #game ok_time_limit run scoreboard players set #game ok_time_limit 300
# 異常値(0以下)は既定値へフォールバック
execute if score #game ok_time_limit matches ..0 run scoreboard players set #game ok_time_limit 300
# 起動直後は必ずロビー状態から
scoreboard players set #game ok_state 0
scoreboard players set #game ok_time_left 0
scoreboard players set #game ok_timer 0
scoreboard players set #game ok_sergeants 0
scoreboard players set #game ok_exemplary 0
scoreboard players set #game ok_deserters 0
scoreboard players set #game ok_neutral 0
# 計算に使う定数
scoreboard players set #const60 ok_var 60
scoreboard players set #const8 ok_var 8

# ---- チームの作成 -------------------------------------------
# 鬼教官(赤系)
team add drill_sergeant {"text":"鬼教官"}
team modify drill_sergeant color red
team modify drill_sergeant displayName {"text":"鬼教官","color":"red"}
team modify drill_sergeant prefix {"text":"[鬼教官] ","color":"red"}
team modify drill_sergeant friendlyFire true
team modify drill_sergeant seeFriendlyInvisibles true
team modify drill_sergeant nametagVisibility always

# 模範兵(黄系) ※捕獲によってのみ発生する
team add exemplary_soldier {"text":"模範兵"}
team modify exemplary_soldier color yellow
team modify exemplary_soldier displayName {"text":"模範兵","color":"yellow"}
team modify exemplary_soldier prefix {"text":"[模範兵] ","color":"yellow"}
team modify exemplary_soldier friendlyFire true
team modify exemplary_soldier seeFriendlyInvisibles true
team modify exemplary_soldier nametagVisibility always

# 脱走兵(緑系)
team add deserter {"text":"脱走兵"}
team modify deserter color green
team modify deserter displayName {"text":"脱走兵","color":"green"}
team modify deserter prefix {"text":"[脱走兵] ","color":"green"}
team modify deserter friendlyFire true
team modify deserter seeFriendlyInvisibles true
team modify deserter nametagVisibility always

# ---- ボスバーの作成 -----------------------------------------
# 既存があれば作り直す(初回はremoveが失敗するが無害)
bossbar remove oni_knights:main
bossbar add oni_knights:main {"text":"Oni Knights"}
bossbar set oni_knights:main color red
bossbar set oni_knights:main style notched_10
bossbar set oni_knights:main visible false

# ---- storage の初期化(未定義なら空リストを用意) -------------
execute unless data storage oni_knights:team_areas drill_sergeant run data modify storage oni_knights:team_areas drill_sergeant set value []
execute unless data storage oni_knights:team_areas deserter run data modify storage oni_knights:team_areas deserter set value []
execute unless data storage oni_knights:bases jail run data modify storage oni_knights:bases jail set value []
execute unless data storage oni_knights:bases waiting_area run data modify storage oni_knights:bases waiting_area set value []
execute unless data storage oni_knights:bases lobby run data modify storage oni_knights:bases lobby set value []

# モード名表示用の文字列を現在のモードに合わせて更新
function oni_knights:internal/update_mode_name

tellraw @a [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"データパックを読み込みました。","color":"gray","bold":false}]
