# 実行者(脱走兵)を最寄りの捕縛所へ移送し「捕縛中」にする
tag @s add ok_jailed
effect give @s minecraft:glowing infinite 0 true
execute at @s run playsound minecraft:block.iron_door.close master @a ~ ~ ~ 1 0.8
# 現在地から一番近い捕縛所マーカーへ転送
execute at @s run tp @s @e[type=armor_stand,tag=ok_jail,limit=1,sort=nearest]
