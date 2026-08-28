# 鬼教官のチーム設定エリアを全削除
data modify storage oni_knights:team_areas drill_sergeant set value []
tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"鬼教官のチーム設定エリアをすべて削除しました。","color":"yellow","bold":false}]
