# 鬼教官をランダムに選出する
# 参加者8人以上なら2人、それ未満なら1人
scoreboard players set #oni_num ok_var 1
execute if score #players ok_var >= #const8 ok_var run scoreboard players set #oni_num ok_var 2

# 1人目
execute as @r[team=deserter] run team join drill_sergeant @s
# 2人目(必要な場合のみ)
execute if score #oni_num ok_var matches 2.. as @r[team=deserter] run team join drill_sergeant @s
