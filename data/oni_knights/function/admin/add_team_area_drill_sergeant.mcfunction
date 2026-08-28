# ============================================================
# 直前に指定した2点を「鬼教官」のチーム設定エリアとして登録
# ============================================================
execute unless entity @e[type=marker,tag=ok_pos1,limit=1] run return run function oni_knights:internal/err_pos
execute unless entity @e[type=marker,tag=ok_pos2,limit=1] run return run function oni_knights:internal/err_pos

# 2点から min / max / 各軸の大きさを算出し storage 用の entry を組み立てる
function oni_knights:internal/build_area_entry

data modify storage oni_knights:team_areas drill_sergeant append from storage oni_knights:tmp entry

# pos1 / pos2 は登録後にリセットする
function oni_knights:internal/clear_area_pos
tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"鬼教官","color":"red","bold":false},{"text":" のチーム設定エリアを追加しました。","color":"white"}]
function oni_knights:admin/list_team_areas
