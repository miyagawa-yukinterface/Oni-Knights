# ============================================================
# ロビー中のみ動作するtick処理
# チーム設定エリア内に入ったプレイヤーを該当チームへ自動振り分け
# ※ start.mcfunction 実行後(state=1)は tick.mcfunction 側で
#   呼ばれなくなるため、ゲーム中の誤爆は発生しない
# ============================================================

# --- 鬼教官エリアの判定 ---
# 登録リストを作業用ストレージへコピーして先頭から順に処理する
data modify storage oni_knights:runtime iter set from storage oni_knights:team_areas drill_sergeant
execute if data storage oni_knights:runtime iter[0] run function oni_knights:internal/area_loop_ds

# --- 脱走兵エリアの判定 ---
data modify storage oni_knights:runtime iter set from storage oni_knights:team_areas deserter
execute if data storage oni_knights:runtime iter[0] run function oni_knights:internal/area_loop_de
