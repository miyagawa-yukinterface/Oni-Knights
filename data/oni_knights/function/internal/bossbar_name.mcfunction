# マクロでボスバーのタイトル文字列を組み立てる
$bossbar set oni_knights:main name [{"text":"[$(mode)] ","color":"gold","bold":true},{"text":"残り $(min):$(pad)$(sec)  ","color":"white","bold":false},{"text":"脱走兵 $(des)","color":"green"},{"text":" / ","color":"gray"},{"text":"鬼教官 $(oni)","color":"red"}]
