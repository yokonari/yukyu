# yukyu

個人向けの年次有給休暇管理アプリです。POC版では、残日数の把握と日々の記録を最短で行えることを優先しています。

実装済み機能の操作方法は[使い方ガイド](USAGE.md)、公開までの残作業は[POCリリース計画](POC_RELEASE_PLAN.md)を参照してください。

## POCの機能範囲

- オンボーディングによる初期設定
- 残有休日数の表示
- 日単位の有休記録
- 付与と繰越の登録・編集
- 時間単位年休の基本管理
- データ初期化

## POCで未対応の機能

- 失効通知
- アプリアイコンのバッジ表示
- オンボーディングでのデータ引き継ぎ

## 技術構成

- Flutter
- Riverpod
- Drift + SQLite

## 開発時の確認

```bash
fvm dart analyze
```

## iOSの実機ビルド

署名に使うチームを `ios/Flutter/Signing.local.xcconfig` に `DEVELOPMENT_TEAM = 自分のTeam ID` の形式で指定します。このファイルはGitの管理対象外です。

## 使用素材

- [LINE Seed JP](https://seed.line.me/index_jp.html) © LY Corporation — [SIL Open Font License 1.1](assets/fonts/OFL.txt)
- Liquid Cheese by [SVGBackgrounds.com](https://www.svgbackgrounds.com/)（ライト・ダークテーマ用に配色を変更）
