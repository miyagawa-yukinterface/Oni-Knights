# 実行者へ3秒(60tick)の捕獲無敵を付与する
tag @s add ok_invuln
scoreboard players set @s ok_invuln 60
execute at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.6 1.6
