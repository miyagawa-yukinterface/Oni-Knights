# 脱走兵側の勝利(制限時間内に逃げ切り)
scoreboard players set #game ok_state 2
title @a title [{"text":"脱走兵側の勝利","color":"green","bold":true}]
title @a subtitle [{"text":"時間切れ!逃げ切り成功","color":"aqua"}]
tellraw @a [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"脱走兵側の勝利!","color":"green","bold":false}]
tellraw @a [{"text":"  結果: ","color":"gray"},{"text":"制限時間内に逃げ切り成功","color":"aqua"},{"text":" (残存 ","color":"gray"},{"score":{"name":"#game","objective":"ok_deserters"},"color":"green"},{"text":" 人)","color":"gray"}]
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
function oni_knights:end
