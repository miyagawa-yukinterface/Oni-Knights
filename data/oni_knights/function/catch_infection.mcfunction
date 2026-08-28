# ============================================================
# [infection] 増え鬼
# 捕まった脱走兵は「模範兵」となり、鬼教官側として狩る側へ転向
# ============================================================
team join exemplary_soldier @s
function oni_knights:internal/kit_exemplary_soldier
# 転向直後に即狩られないよう短い無敵を付与
function oni_knights:internal/give_invuln

execute at @s run playsound minecraft:entity.evoker.prepare_summon master @a ~ ~ ~ 1 1.2
title @s title [{"text":"教化完了","color":"yellow","bold":true}]
title @s subtitle [{"text":"あなたは模範兵になりました","color":"gold"}]
tellraw @a [{"text":"[Oni Knights] ","color":"red","bold":true},{"selector":"@s","color":"yellow"},{"text":" が模範兵に転向しました!","color":"white","bold":false}]
