# ============================================================
# ok_pos1 / ok_pos2 マーカーから直方体エリアの entry を組み立てる
#   entry = { min:{x,y,z}, max:{x,y,z}, x,y,z(=min), dx,dy,dz(=各軸の大きさ) }
#   x,y,z,dx,dy,dz はマクロでセレクタに直接埋め込むためのフラットな複製
# ============================================================
execute store result score #p1x ok_var run data get entity @e[type=marker,tag=ok_pos1,limit=1] Pos[0]
execute store result score #p1y ok_var run data get entity @e[type=marker,tag=ok_pos1,limit=1] Pos[1]
execute store result score #p1z ok_var run data get entity @e[type=marker,tag=ok_pos1,limit=1] Pos[2]
execute store result score #p2x ok_var run data get entity @e[type=marker,tag=ok_pos2,limit=1] Pos[0]
execute store result score #p2y ok_var run data get entity @e[type=marker,tag=ok_pos2,limit=1] Pos[1]
execute store result score #p2z ok_var run data get entity @e[type=marker,tag=ok_pos2,limit=1] Pos[2]

# 最小値は演算子 < 、最大値は演算子 > で求める
scoreboard players operation #minx ok_var = #p1x ok_var
scoreboard players operation #minx ok_var < #p2x ok_var
scoreboard players operation #miny ok_var = #p1y ok_var
scoreboard players operation #miny ok_var < #p2y ok_var
scoreboard players operation #minz ok_var = #p1z ok_var
scoreboard players operation #minz ok_var < #p2z ok_var
scoreboard players operation #maxx ok_var = #p1x ok_var
scoreboard players operation #maxx ok_var > #p2x ok_var
scoreboard players operation #maxy ok_var = #p1y ok_var
scoreboard players operation #maxy ok_var > #p2y ok_var
scoreboard players operation #maxz ok_var = #p1z ok_var
scoreboard players operation #maxz ok_var > #p2z ok_var

# セレクタの dx/dy/dz は max - min 。これで min〜max のブロックが範囲に含まれる
scoreboard players operation #dx ok_var = #maxx ok_var
scoreboard players operation #dx ok_var -= #minx ok_var
scoreboard players operation #dy ok_var = #maxy ok_var
scoreboard players operation #dy ok_var -= #miny ok_var
scoreboard players operation #dz ok_var = #maxz ok_var
scoreboard players operation #dz ok_var -= #minz ok_var

data modify storage oni_knights:tmp entry set value {min:{x:0,y:0,z:0},max:{x:0,y:0,z:0},x:0,y:0,z:0,dx:0,dy:0,dz:0}
execute store result storage oni_knights:tmp entry.min.x int 1 run scoreboard players get #minx ok_var
execute store result storage oni_knights:tmp entry.min.y int 1 run scoreboard players get #miny ok_var
execute store result storage oni_knights:tmp entry.min.z int 1 run scoreboard players get #minz ok_var
execute store result storage oni_knights:tmp entry.max.x int 1 run scoreboard players get #maxx ok_var
execute store result storage oni_knights:tmp entry.max.y int 1 run scoreboard players get #maxy ok_var
execute store result storage oni_knights:tmp entry.max.z int 1 run scoreboard players get #maxz ok_var
execute store result storage oni_knights:tmp entry.x int 1 run scoreboard players get #minx ok_var
execute store result storage oni_knights:tmp entry.y int 1 run scoreboard players get #miny ok_var
execute store result storage oni_knights:tmp entry.z int 1 run scoreboard players get #minz ok_var
execute store result storage oni_knights:tmp entry.dx int 1 run scoreboard players get #dx ok_var
execute store result storage oni_knights:tmp entry.dy int 1 run scoreboard players get #dy ok_var
execute store result storage oni_knights:tmp entry.dz int 1 run scoreboard players get #dz ok_var
# 一覧表示用に最大座標もフラットに複製しておく
execute store result storage oni_knights:tmp entry.mx int 1 run scoreboard players get #maxx ok_var
execute store result storage oni_knights:tmp entry.my int 1 run scoreboard players get #maxy ok_var
execute store result storage oni_knights:tmp entry.mz int 1 run scoreboard players get #maxz ok_var
