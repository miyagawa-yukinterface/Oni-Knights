# 待機エリアを全削除(storage のリストと目印マーカーの両方)
data modify storage oni_knights:bases waiting_area set value []
kill @e[type=armor_stand,tag=ok_wait]
tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"待機エリアをすべて削除しました。","color":"yellow","bold":false}]
