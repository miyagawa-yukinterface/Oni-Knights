# 凍結中プレイヤー @s を解凍する
function oni_knights:internal/freeze_remove
# 解凍後の連続タッチ防止に数秒の無敵時間を付与
function oni_knights:internal/give_invuln

execute at @s run playsound minecraft:entity.player.levelup master @a ~ ~ ~ 1 1.4
execute at @s run particle minecraft:happy_villager ~ ~1 ~ 0.3 0.6 0.3 0.02 20
title @s title [{"text":"解凍!","color":"green","bold":true}]
title @s subtitle [{"text":"逃げ切ろう","color":"aqua"}]
tellraw @a [{"text":"[Oni Knights] ","color":"red","bold":true},{"selector":"@s","color":"green"},{"text":" が解凍されました!","color":"white","bold":false}]
