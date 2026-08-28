# keidoro モードに必要な捕縛所が未登録
tellraw @s [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"開始できません: 捕縛所が1つも登録されていません。","color":"red","bold":false}]
tellraw @s [{"text":"  /function oni_knights:admin/add_jail","color":"gray"},{"text":" で登録してください。","color":"gray"}]
