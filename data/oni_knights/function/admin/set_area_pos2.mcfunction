# ============================================================
# チーム設定エリアの2点目を指定 (管理者用)
#   範囲の2点目に立って実行する
# ============================================================
kill @e[type=marker,tag=ok_pos2]
execute at @s align xyz run summon minecraft:marker ~ ~ ~ {Tags:["ok_pos2"]}

execute store result score #p2x ok_var run data get entity @e[type=marker,tag=ok_pos2,limit=1] Pos[0]
execute store result score #p2y ok_var run data get entity @e[type=marker,tag=ok_pos2,limit=1] Pos[1]
execute store result score #p2z ok_var run data get entity @e[type=marker,tag=ok_pos2,limit=1] Pos[2]

tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"2点目を設定: ","color":"white","bold":false},{"score":{"name":"#p2x","objective":"ok_var"},"color":"aqua"},{"text":" ","color":"gray"},{"score":{"name":"#p2y","objective":"ok_var"},"color":"aqua"},{"text":" ","color":"gray"},{"score":{"name":"#p2z","objective":"ok_var"},"color":"aqua"}]
tellraw @s [{"text":"  続けて ","color":"gray"},{"text":"add_team_area_drill_sergeant","color":"red"},{"text":" / ","color":"gray"},{"text":"add_team_area_deserter","color":"green"},{"text":" を実行してください。","color":"gray"}]
