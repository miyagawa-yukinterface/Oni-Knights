# ============================================================
# ゲーム終了時の後処理
#  勝敗判定から自動で呼ばれるほか、
#  /function oni_knights:admin/reset からも呼ばれる
# ============================================================

# 進行状態をロビーへ戻す(以降 lobby_tick が再開する)
scoreboard players set #game ok_state 0
scoreboard players set #game ok_timer 0

# ボスバーを非表示に
bossbar set oni_knights:main visible false
bossbar set oni_knights:main players

# 凍結用の属性モディファイアを解除(タグ削除より先に行う)
execute as @a[tag=ok_frozen] run function oni_knights:internal/freeze_remove

# 全プレイヤーの装備をクリア
clear @a

# 全ステータス効果を除去
effect clear @a

# 凍結・捕縛・脱落・無敵などの関連タグをすべて除去
tag @a remove ok_frozen
tag @a remove ok_jailed
tag @a remove ok_out
tag @a remove ok_invuln
scoreboard players reset @a ok_invuln

# ゲームモードをサバイバルへ戻す
gamemode survival @a

# 登録済みロビー地点(ランダム)へ全員転送
execute as @a run function oni_knights:internal/to_lobby

# チーム所属を解除(次回はロビーのチーム設定エリアで再度振り分ける)
team leave @a

# 残り人数系のスコアをリセット
# ※ ゲームモード(ok_game_mode)と制限時間の設定値(ok_time_limit)は維持する
scoreboard players set #game ok_sergeants 0
scoreboard players set #game ok_exemplary 0
scoreboard players set #game ok_deserters 0
scoreboard players set #game ok_neutral 0
scoreboard players set #game ok_time_left 0
scoreboard players set #start_total ok_var 0

tellraw @a [{"text":"[Oni Knights] ","color":"red","bold":true},{"text":"ゲームを終了しました。ロビーへ戻ります。","color":"gray","bold":false}]
