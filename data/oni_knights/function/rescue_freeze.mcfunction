# ============================================================
# [freeze] 解凍判定(毎tick)
# 未凍結の脱走兵が凍結中の仲間へ近接タッチすると解凍する
# ============================================================
execute as @a[team=deserter,tag=!ok_frozen,tag=!ok_out] at @s as @a[team=deserter,tag=ok_frozen,distance=..1.5] run function oni_knights:internal/rescue_freeze_do
