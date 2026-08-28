# simple モードに必要な待機エリアが未登録
tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"開始できません: 待機エリアが1つも登録されていません。","color":"red","bold":false}]
tellraw @s [{"text":"  /function oni_knights:admin/add_waiting_area","color":"gray"},{"text":" で登録してください。","color":"gray"}]
