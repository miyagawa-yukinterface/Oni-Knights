# ============================================================
# 勝敗判定
#  - 残存脱走兵が0人 → 鬼教官側の勝利
#    (全員が無力化された場合だけでなく、ログアウト等で
#     残存カウントが0になった場合も同様に扱う)
#  - 制限時間切れで1人でも残存 → 脱走兵側の勝利
# ============================================================
execute if score #game ok_deserters matches ..0 run function oni_knights:internal/win_sergeant
execute if score #game ok_state matches 1 if score #game ok_time_left matches ..0 if score #game ok_deserters matches 1.. run function oni_knights:internal/win_deserter
execute if score #game ok_state matches 1 if score #game ok_time_left matches ..0 if score #game ok_deserters matches ..0 run function oni_knights:internal/win_sergeant
