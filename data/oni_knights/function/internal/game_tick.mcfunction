# ============================================================
# ゲーム進行中の毎tick処理
# ============================================================

# --- 無敵時間のカウントダウン ---
scoreboard players remove @a[tag=ok_invuln] ok_invuln 1
execute as @a[tag=ok_invuln,scores={ok_invuln=..0}] run function oni_knights:internal/invuln_end

# --- 人数の再集計 ---
function oni_knights:internal/count

# --- モードごとの常時処理(救出判定など) ---
execute if score #game ok_game_mode matches 2 run function oni_knights:rescue_keidoro
execute if score #game ok_game_mode matches 3 run function oni_knights:rescue_freeze

# --- 状態表示(アクションバー) ---
function oni_knights:internal/actionbar

# --- 1秒経過ごとに残り時間を減らす ---
scoreboard players add #game ok_timer 1
execute if score #game ok_timer matches 20.. run function oni_knights:internal/second

# --- ボスバー更新 ---
function oni_knights:internal/bossbar

# --- 勝敗判定 ---
function oni_knights:internal/check_win
