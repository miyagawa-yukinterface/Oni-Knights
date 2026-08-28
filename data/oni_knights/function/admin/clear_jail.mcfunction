# 捕縛所を全削除(storage のリストと目印マーカーの両方)
data modify storage oni_knights:bases jail set value []
kill @e[type=armor_stand,tag=ok_jail]
tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"捕縛所をすべて削除しました。","color":"yellow","bold":false}]
