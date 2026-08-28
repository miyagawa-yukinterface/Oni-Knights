# ============================================================
# 毎tick実行される親関数。進行状態によって処理を振り分ける
# ============================================================

# ロビー中(state=0)のみチーム設定エリアの自動振り分けを行う
execute if score #game ok_state matches 0 run function oni_knights:lobby_tick

# ゲーム中(state=1)の処理
execute if score #game ok_state matches 1 run function oni_knights:internal/game_tick
