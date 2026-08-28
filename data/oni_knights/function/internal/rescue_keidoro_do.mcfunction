# 捕縛中プレイヤー @s を解放する
function oni_knights:internal/jail_release
# 救出後の連続タッチ防止に数秒の無敵時間を付与
function oni_knights:internal/give_invuln

execute at @s run playsound minecraft:block.iron_door.open master @a ~ ~ ~ 1 1.2
title @s title [{"text":"解放!","color":"green","bold":true}]
title @s subtitle [{"text":"逃げ切ろう","color":"aqua"}]
tellraw @a [{"text":"[Oni Knights] ","color":"red","bold":true},{"selector":"@s","color":"green"},{"text":" が救出されました!","color":"white","bold":false}]
