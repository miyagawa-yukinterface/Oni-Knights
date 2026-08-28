# Oni Knights

Minecraft **1.21.11** 向けの「鬼ごっこ」系ミニゲーム データパックです。
コマンドブロックを一切使わず、データパックのみで完結します。

- データパック名: **Oni Knights**
- namespace: `oni_knights`
- 対応バージョン: Minecraft 1.21.11

---

## 導入

1. このリポジトリ一式(`pack.mcmeta` と `data/`)をワールドの `datapacks/Oni-Knights/` へ配置
2. ワールドに入って `/reload`
3. `[Oni Knights] データパックを読み込みました。` が表示されれば導入完了

> `pack.mcmeta` は `pack_format: 88` に加えて `min_format` / `max_format` /
> `supported_formats` (81〜99) を指定しているため、1.21.7〜1.21.11 系で読み込めます。
> 「新しい/古いバージョン向け」と警告が出る場合は `pack_format` の値だけを
> 実行中のバージョンに合わせて書き換えてください。

---

## ゲームモード

| 番号 | ID | 表示名 | 捕まったときの挙動 |
|---|---|---|---|
| 0 | `simple` | 単純鬼ごっこ | 最寄りの**待機エリア**へ転送され脱落(アドベンチャーモードで観戦) |
| 1 | `infection` | 増え鬼 | **模範兵**になり鬼教官側へ転向(増殖型) |
| 2 | `keidoro` | ケイドロ | 最寄りの**捕縛所**へ移送され捕縛中。仲間のタッチで解放 |
| 3 | `freeze` | 氷鬼 | その場で凍結(移動不可 + 金床サウンド)。仲間のタッチで解凍 |

### 勝敗

- 制限時間内に鬼教官側が脱走兵を全員無力化 → **鬼教官側の勝利**
  - simple → 「全脱走兵を制圧」
  - infection → 「全脱走兵、教化完了」
  - keidoro → 「全脱走兵を収監」
  - freeze → 「全脱走兵を凍結制圧」
- 制限時間切れの時点で1人でも無力化されていない脱走兵が残っていれば → **脱走兵側の勝利**
- ログアウト等で残存脱走兵カウントが0になった場合も鬼教官側の勝利として処理されます

---

## チーム

| チーム | 表示名 | 色 | 備考 |
|---|---|---|---|
| `drill_sergeant` | 鬼教官 | 赤 | スピードII + 赤い革防具フルセット + グロウィング |
| `exemplary_soldier` | 模範兵 | 黄 | スピードI + 橙系の革防具(頭・胸のみ)。**ゲーム中の捕獲でのみ発生** |
| `deserter` | 脱走兵 | 緑 | 開始直後に3秒の捕獲無敵 |

---

## 管理者コマンド

すべて `/function oni_knights:...` の形式で実行します(op 権限での実行を前提)。

### 進行

| コマンド | 内容 |
|---|---|
| `admin/start` | ゲーム開始 |
| `admin/reset` | 進行中のゲームを強制終了しロビー状態へ戻す |
| `admin/set_mode {mode:0}` | モード切替(0=simple / 1=infection / 2=keidoro / 3=freeze) |
| `admin/set_time {sec:300}` | 制限時間(秒)の設定。開始前に実行 |

> `set_mode` / `set_time` はマクロ関数です。**必ず `{...}` の引数を付けて**実行してください。
> 不正値のときは自動的に既定値(モード=simple / 時間=300秒)へフォールバックします。

### チーム設定エリア(ロビー用)

ロビー中に、指定した直方体エリアに入ったプレイヤーを自動でチームへ振り分けます。
各チームにつき複数エリアを登録できます。

| コマンド | 内容 |
|---|---|
| `admin/set_area_pos1` | 範囲の1点目を現在地に指定 |
| `admin/set_area_pos2` | 範囲の2点目を現在地に指定 |
| `admin/add_team_area_drill_sergeant` | 指定中の2点を鬼教官エリアとして登録(pos1/pos2 はリセット) |
| `admin/add_team_area_deserter` | 指定中の2点を脱走兵エリアとして登録(pos1/pos2 はリセット) |
| `admin/clear_team_areas_drill_sergeant` | 鬼教官エリアを全削除 |
| `admin/clear_team_areas_deserter` | 脱走兵エリアを全削除 |
| `admin/list_team_areas` | 登録済みエリア一覧を表示 |

- 自動振り分けは**ロビー中(ゲーム開始前)のみ**動作します。`admin/start` 実行後は停止します(誤爆防止)
- 既に別チームに所属していた場合、最後に入ったエリアのチームで上書きされます
- エリアに一度も入らなかったプレイヤーは、開始時に自動で**脱走兵**になります

### 拠点(捕縛所 / 待機エリア / ロビー地点)

いずれも複数登録できます。登録すると storage への座標保存と同時に、
完全不可視のマーカー(armor_stand / `Invisible:1b` `Marker:1b`)が現地に設置されます。

| コマンド | 内容 |
|---|---|
| `admin/add_jail` / `admin/clear_jail` / `admin/list_jail` | 捕縛所(keidoro用) |
| `admin/add_waiting_area` / `admin/clear_waiting_area` / `admin/list_waiting_area` | 待機エリア(simple用) |
| `admin/add_lobby` / `admin/clear_lobby` / `admin/list_lobby` | ロビー地点(終了後の送還先) |

- 捕縛所・待機エリアへの転送は、捕まった脱走兵の**現在地から一番近い**マーカー(`sort=nearest`)が選ばれます
- ロビー地点への送還は登録済み地点から**ランダム**に選ばれます
- `clear_*` は storage のリストと目印マーカーの両方を削除します

---

## 開始条件

`admin/start` は次の場合に開始をブロックします。

- すでにゲームが進行中
- 参加プレイヤーが2人未満
- simple モードで待機エリアが1つも未登録
- keidoro モードで捕縛所が1つも未登録
- 脱走兵が1人もいない(全員が鬼教官エリアに入っていた場合など)

次の場合は**警告のみ**を出して開始します(補助機能のため)。

- 鬼教官 / 脱走兵のチーム設定エリアが未登録
- ロビー地点が未登録

---

## セットアップ手順の例(ケイドロ)

```
# 1. 捕縛所を置きたい場所に立って
/function oni_knights:admin/add_jail

# 2. 終了後に戻したい場所に立って
/function oni_knights:admin/add_lobby

# 3. 鬼教官エリアの2点を指定して登録
/function oni_knights:admin/set_area_pos1
/function oni_knights:admin/set_area_pos2
/function oni_knights:admin/add_team_area_drill_sergeant

# 4. 脱走兵エリアの2点を指定して登録
/function oni_knights:admin/set_area_pos1
/function oni_knights:admin/set_area_pos2
/function oni_knights:admin/add_team_area_deserter

# 5. モードと制限時間を設定
/function oni_knights:admin/set_mode {mode:2}
/function oni_knights:admin/set_time {sec:300}

# 6. 全員がロビーのエリアに入ったら開始
/function oni_knights:admin/start
```

---

## 捕獲判定について

タッチ判定ではなく、**鬼教官 / 模範兵から脱走兵への通常攻撃(近接)によるダメージ発生**を
トリガーとしています(`data/oni_knights/advancement/catch.json` の
`minecraft:entity_hurt_player` トリガー)。

- `gamerule pvp` は `admin/start` で `true` に設定されます
- 近接攻撃・武器攻撃・チーム内攻撃(フレンドリーファイア)は制限していません
- 矢などの遠隔攻撃は `direct_entity` がプレイヤーでないため捕獲になりません

---

## スコアボード目的

| 目的 | 用途 |
|---|---|
| `ok_game_mode` | ゲームモード(0〜3)。fake player `#game` |
| `ok_time_limit` | 制限時間の設定値(秒)。既定 300 |
| `ok_time_left` | 残り時間(秒) |
| `ok_state` | 進行状態(0=ロビー / 1=進行中 / 2=判定直後) |
| `ok_sergeants` | 鬼教官の人数 |
| `ok_exemplary` | 模範兵の人数 |
| `ok_deserters` | 残存(無力化されていない)脱走兵の人数 |
| `ok_neutral` | 無力化済み人数 |
| `ok_var` | 内部計算用 |
| `ok_timer` | 1秒カウント用の tick 蓄積 |
| `ok_invuln` | 各プレイヤーの無敵時間(tick) |

マクロを使わずに直接設定することもできます。

```
/scoreboard players set #game ok_game_mode 3
/scoreboard players set #game ok_time_limit 240
```

---

## タグ

| タグ | 意味 |
|---|---|
| `ok_out` | simple で脱落し待機エリアにいる |
| `ok_jailed` | keidoro で捕縛中 |
| `ok_frozen` | freeze で凍結中 |
| `ok_invuln` | 捕獲無敵時間中(開始直後・救出直後) |
| `ok_jail` / `ok_wait` / `ok_lobby` | 拠点マーカー(armor_stand)用 |
| `ok_pos1` / `ok_pos2` | エリア指定用の一時マーカー(marker) |

---

## 終了時の処理(`end.mcfunction`)

- 全プレイヤーの装備をクリア(`clear @a`)
- 全ステータス効果を除去(`effect clear @a`)
- 凍結用の属性モディファイアを解除
- `ok_frozen` / `ok_jailed` / `ok_out` / `ok_invuln` タグをすべて除去
- ゲームモードをサバイバルへ戻す
- 登録済みロビー地点(ランダム)へ全員を転送
- チーム所属を解除(次回はロビーのチーム設定エリアで再度振り分け)
- 残り人数系スコアをリセット。**ゲームモードと制限時間の設定値は維持**

---

## 途中離脱・再接続

- ログアウトしたプレイヤーはその時点で脱落扱いです(状態の保存・復元は行いません)
- 再接続時は通常のサバイバル状態として扱われます。手動でロビーへ移動してください

---

## ファイル構成

```
pack.mcmeta
data/
  minecraft/tags/function/
    load.json                 # oni_knights:load を自動実行
    tick.json                 # oni_knights:tick を自動実行
  oni_knights/
    advancement/
      catch.json              # 捕獲イベントの検知
    function/
      load.mcfunction         # スコアボード・チーム・ボスバーの初期化
      tick.mcfunction         # 毎tickの親関数(状態で振り分け)
      lobby_tick.mcfunction   # ロビー中のチーム自動振り分け
      catch.mcfunction        # 捕獲イベント(モード分岐の親)
      catch_simple.mcfunction
      catch_infection.mcfunction
      catch_keidoro.mcfunction
      catch_freeze.mcfunction
      rescue_keidoro.mcfunction
      rescue_freeze.mcfunction
      end.mcfunction          # 終了時の後処理
      admin/                  # 管理者コマンド群
      internal/               # 内部処理(直接実行はしない)
```

`internal/` 以下は他の関数から呼ばれる補助関数です。手動で実行する必要はありません。
