# 実行者を登録済みロビー地点のいずれか(ランダム)へ転送する
execute if entity @e[type=armor_stand,tag=ok_lobby,limit=1] run tp @s @e[type=armor_stand,tag=ok_lobby,limit=1,sort=random]
