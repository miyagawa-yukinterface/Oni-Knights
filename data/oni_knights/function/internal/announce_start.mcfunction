# 開始時のアナウンス
data modify storage oni_knights:tmp msg set value {mode_name:""}
data modify storage oni_knights:tmp msg.mode_name set from storage oni_knights:runtime mode_name

function oni_knights:internal/announce_start_msg with storage oni_knights:tmp msg
tellraw @a [{"text":"  鬼教官: ","color":"red"},{"score":{"name":"#game","objective":"ok_sergeants"},"color":"white"},{"text":" 人 / 脱走兵: ","color":"green"},{"score":{"name":"#game","objective":"ok_deserters"},"color":"white"},{"text":" 人","color":"gray"}]
tellraw @a [{"text":"  制限時間: ","color":"gray"},{"score":{"name":"#game","objective":"ok_time_limit"},"color":"gold"},{"text":" 秒","color":"gray"}]
title @a title [{"text":"START!","color":"red","bold":true}]
function oni_knights:internal/announce_start_sub with storage oni_knights:tmp msg
execute as @a at @s run playsound minecraft:entity.ender_dragon.growl master @s ~ ~ ~ 0.6 1.4
