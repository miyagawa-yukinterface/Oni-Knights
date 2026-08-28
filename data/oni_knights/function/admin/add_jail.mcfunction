# ============================================================
# 捕縛所(ケイドロ用)を現在地に追加登録 (管理者用)
#   storage への座標保存と目印マーカーの設置を同時に行う二重管理
# ============================================================
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,Tags:["ok_jail","ok_marker"]}
function oni_knights:internal/capture_pos
data modify storage oni_knights:bases jail append from storage oni_knights:tmp point

tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"捕縛所を追加しました。","color":"white","bold":false}]
function oni_knights:admin/list_jail
