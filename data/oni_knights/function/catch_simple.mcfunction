# ============================================================
# [simple] 単純鬼ごっこ
# 捕まった脱走兵は最寄りの待機エリアへ転送され脱落
# ============================================================
function oni_knights:internal/to_waiting

execute at @s run playsound minecraft:entity.player.hurt master @a ~ ~ ~ 1 0.7
title @s title [{"text":"脱落","color":"dark_red","bold":true}]
title @s subtitle [{"text":"待機エリアへ転送されました","color":"gray"}]
tellraw @a [{"text":"[Oni Knights] ","color":"red","bold":true},{"selector":"@s","color":"green"},{"text":" が制圧されました!","color":"white","bold":false}]
