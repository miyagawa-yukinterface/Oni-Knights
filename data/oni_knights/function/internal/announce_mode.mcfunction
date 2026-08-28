# モード変更のアナウンス
# マクロ引数用に必要なキーだけを持つ小さな複合を作ってから渡す
data modify storage oni_knights:tmp msg set value {mode_name:""}
data modify storage oni_knights:tmp msg.mode_name set from storage oni_knights:runtime mode_name
function oni_knights:internal/announce_mode_msg with storage oni_knights:tmp msg
