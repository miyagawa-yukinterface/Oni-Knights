# ロビー地点を全削除(storage のリストと目印マーカーの両方)
data modify storage oni_knights:bases lobby set value []
kill @e[type=armor_stand,tag=ok_lobby]
tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"ロビー地点をすべて削除しました。","color":"yellow","bold":false}]
