# 1件分の直方体エリア内にいる「まだ鬼教官でない」プレイヤーをチームへ加入させる
# x,y,z = エリアの最小座標 / dx,dy,dz = 各軸の大きさ
$execute as @a[team=!drill_sergeant,x=$(x),y=$(y),z=$(z),dx=$(dx),dy=$(dy),dz=$(dz)] run function oni_knights:internal/join_drill_sergeant
