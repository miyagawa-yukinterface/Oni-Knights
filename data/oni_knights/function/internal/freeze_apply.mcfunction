# 実行者(脱走兵)をその場で凍結する
tag @s add ok_frozen
# 移動速度・ジャンプ力を0にして移動不可にする
attribute @s minecraft:movement_speed modifier add oni_knights:freeze -1 add_multiplied_total
attribute @s minecraft:jump_strength modifier add oni_knights:freeze -1 add_multiplied_total
# 見た目でも凍結が分かるように
effect give @s minecraft:glowing infinite 0 true
effect give @s minecraft:mining_fatigue infinite 2 true
# 凍結の瞬間に金床のサウンド
execute at @s run playsound minecraft:block.anvil.land master @a ~ ~ ~ 1 1
execute at @s run particle minecraft:snowflake ~ ~1 ~ 0.3 0.6 0.3 0.02 30
