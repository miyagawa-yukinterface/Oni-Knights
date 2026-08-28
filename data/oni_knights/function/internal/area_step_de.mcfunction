# 1件分の直方体エリア内にいる「まだ脱走兵でない」プレイヤーをチームへ加入させる
$execute as @a[team=!deserter,x=$(x),y=$(y),z=$(z),dx=$(dx),dy=$(dy),dz=$(dz)] run function oni_knights:internal/join_deserter
