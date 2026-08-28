# ============================================================
# [freeze] 氷鬼
# 捕まった脱走兵はその場で凍結(移動不可 + 金床サウンド)
# 凍結中は捕獲対象から除外される(catch.mcfunction 側で判定)
# ============================================================
function oni_knights:internal/freeze_apply

title @s title [{"text":"凍結","color":"aqua","bold":true}]
title @s subtitle [{"text":"仲間のタッチで解凍されます","color":"blue"}]
tellraw @a [{"text":"[Oni Knights] ","color":"red","bold":true},{"selector":"@s","color":"green"},{"text":" が凍結しました!","color":"white","bold":false}]
