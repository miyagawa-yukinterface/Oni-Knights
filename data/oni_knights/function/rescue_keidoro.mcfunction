# ============================================================
# [keidoro] 救出判定(毎tick)
# 未捕縛の脱走兵が捕縛中の仲間へ近接タッチすると解放する
# ============================================================
execute as @a[team=deserter,tag=!ok_jailed,tag=!ok_out] at @s as @a[team=deserter,tag=ok_jailed,distance=..1.5] run function oni_knights:internal/rescue_keidoro_do
