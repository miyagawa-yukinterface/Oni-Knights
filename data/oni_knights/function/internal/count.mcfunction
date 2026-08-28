# 各チーム人数と無力化済み人数を数え直す
# 「無力化されていない脱走兵」= 脱落(ok_out)/捕縛(ok_jailed)/凍結(ok_frozen) のいずれでもない脱走兵
scoreboard players set #game ok_sergeants 0
scoreboard players set #game ok_exemplary 0
scoreboard players set #game ok_deserters 0

execute store result score #game ok_sergeants if entity @a[team=drill_sergeant]
execute store result score #game ok_exemplary if entity @a[team=exemplary_soldier]
execute store result score #game ok_deserters if entity @a[team=deserter,tag=!ok_out,tag=!ok_jailed,tag=!ok_frozen]

# 無力化済み = 開始時の脱走兵総数 - 現在の残存脱走兵数
scoreboard players operation #game ok_neutral = #start_total ok_var
scoreboard players operation #game ok_neutral -= #game ok_deserters
# マイナスにはしない
execute if score #game ok_neutral matches ..-1 run scoreboard players set #game ok_neutral 0
