# ============================================================
# チーム設定エリアの1点目を指定 (管理者用)
#   範囲の1点目に立って実行する
# ============================================================
kill @e[type=marker,tag=ok_pos1]
# ブロック座標へ丸めた位置に一時マーカーを設置する
execute at @s align xyz run summon minecraft:marker ~ ~ ~ {Tags:["ok_pos1"]}

execute store result score #p1x ok_var run data get entity @e[type=marker,tag=ok_pos1,limit=1] Pos[0]
execute store result score #p1y ok_var run data get entity @e[type=marker,tag=ok_pos1,limit=1] Pos[1]
execute store result score #p1z ok_var run data get entity @e[type=marker,tag=ok_pos1,limit=1] Pos[2]

tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"1点目を設定: ","color":"white","bold":false},{"score":{"name":"#p1x","objective":"ok_var"},"color":"aqua"},{"text":" ","color":"gray"},{"score":{"name":"#p1y","objective":"ok_var"},"color":"aqua"},{"text":" ","color":"gray"},{"score":{"name":"#p1z","objective":"ok_var"},"color":"aqua"}]
