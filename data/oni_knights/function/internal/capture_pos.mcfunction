# 実行者の足元のブロック座標を storage oni_knights:tmp point へ保存する
# (負の座標でも正しく切り下げるため align xyz したマーカーを経由する)
kill @e[type=marker,tag=ok_capture]
execute at @s align xyz run summon minecraft:marker ~ ~ ~ {Tags:["ok_capture"]}
data modify storage oni_knights:tmp point set value {x:0,y:0,z:0}
execute store result storage oni_knights:tmp point.x int 1 run data get entity @e[type=marker,tag=ok_capture,limit=1] Pos[0]
execute store result storage oni_knights:tmp point.y int 1 run data get entity @e[type=marker,tag=ok_capture,limit=1] Pos[1]
execute store result storage oni_knights:tmp point.z int 1 run data get entity @e[type=marker,tag=ok_capture,limit=1] Pos[2]
kill @e[type=marker,tag=ok_capture]
