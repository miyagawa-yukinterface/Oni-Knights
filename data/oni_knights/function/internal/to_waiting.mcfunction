# 実行者を最寄りの待機エリアへ転送し、観戦待機状態にする
tag @s add ok_out
execute at @s run tp @s @e[type=armor_stand,tag=ok_wait,limit=1,sort=nearest]
# アドベンチャーモードにして待機状態を保つ
gamemode adventure @s
effect clear @s
effect give @s minecraft:resistance infinite 4 true
effect give @s minecraft:saturation infinite 0 true
item replace entity @s armor.head with air
item replace entity @s armor.chest with air
item replace entity @s armor.legs with air
item replace entity @s armor.feet with air
