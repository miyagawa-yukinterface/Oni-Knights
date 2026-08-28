# 模範兵の能力・装備(鬼教官より一段階弱い)
# スピードI + 同色系(オレンジ〜黄)の簡易装備(頭と胸のみ)
effect clear @s minecraft:speed
effect give @s minecraft:speed infinite 0 true
effect give @s minecraft:glowing infinite 0 true
item replace entity @s armor.head with minecraft:leather_helmet[minecraft:dyed_color=16755200,minecraft:unbreakable={}]
item replace entity @s armor.chest with minecraft:leather_chestplate[minecraft:dyed_color=16755200,minecraft:unbreakable={}]
item replace entity @s armor.legs with air
item replace entity @s armor.feet with air
