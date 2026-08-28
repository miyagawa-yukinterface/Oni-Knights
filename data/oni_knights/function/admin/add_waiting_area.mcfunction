# ============================================================
# 待機エリア(simple用)を現在地に追加登録 (管理者用)
# ============================================================
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,Tags:["ok_wait","ok_marker"]}
function oni_knights:internal/capture_pos
data modify storage oni_knights:bases waiting_area append from storage oni_knights:tmp point

tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"待機エリアを追加しました。","color":"white","bold":false}]
function oni_knights:admin/list_waiting_area
