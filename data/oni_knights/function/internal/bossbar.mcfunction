# ボスバーへ「モード名・残り時間・残存脱走兵数」を表示する

# 残り時間を分と秒に分解
scoreboard players operation #bmin ok_var = #game ok_time_left
scoreboard players operation #bmin ok_var /= #const60 ok_var
scoreboard players operation #bsec ok_var = #game ok_time_left
scoreboard players operation #bsec ok_var %= #const60 ok_var

execute store result storage oni_knights:runtime bar.min int 1 run scoreboard players get #bmin ok_var
execute store result storage oni_knights:runtime bar.sec int 1 run scoreboard players get #bsec ok_var
execute store result storage oni_knights:runtime bar.des int 1 run scoreboard players get #game ok_deserters
execute store result storage oni_knights:runtime bar.oni int 1 run scoreboard players get #game ok_sergeants
data modify storage oni_knights:runtime bar.mode set from storage oni_knights:runtime mode_name

# 秒のゼロ埋め用
data modify storage oni_knights:runtime bar.pad set value ""
execute if score #bsec ok_var matches ..9 run data modify storage oni_knights:runtime bar.pad set value "0"

function oni_knights:internal/bossbar_name with storage oni_knights:runtime bar

# バーの残量を残り時間に同期
execute store result bossbar oni_knights:main value run scoreboard players get #game ok_time_left
