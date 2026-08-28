# 脱走兵のチーム設定エリアを全削除
data modify storage oni_knights:team_areas deserter set value []
tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"脱走兵のチーム設定エリアをすべて削除しました。","color":"yellow","bold":false}]
