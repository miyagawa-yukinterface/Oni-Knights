# ============================================================
# [keidoro] ケイドロ
# 捕まった脱走兵は最寄りの捕縛所へ移送され「捕縛中」になる
# ============================================================
function oni_knights:internal/jail_apply

title @s title [{"text":"収監","color":"gold","bold":true}]
title @s subtitle [{"text":"仲間のタッチで解放されます","color":"yellow"}]
tellraw @a [{"text":"[Oni Knights] ","color":"red","bold":true},{"selector":"@s","color":"green"},{"text":" が収監されました!","color":"white","bold":false}]
