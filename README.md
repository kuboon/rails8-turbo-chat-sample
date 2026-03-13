# Rails 8 Turbo Chat Sample

Rails 8 を使ったグループチャットアプリのサンプルです。

## 機能

- **ユーザー認証**: メールアドレスとパスワードでサインアップ・サインイン
- **ルーム管理**: チャットルームの作成
- **招待機能**: ルームオーナーがメールアドレスでユーザーを招待
- **リアルタイムチャット**: Turbo Streams によるリアルタイムメッセージ更新

## 技術スタック

- Ruby on Rails 8
- SQLite3
- Solid Queue (バックグラウンドジョブ)
- Solid Cable (Action Cable アダプター)
- Solid Cache (キャッシュ)
- Hotwire (Turbo + Stimulus)
- Propshaft (アセットパイプライン)
- importmap-rails

## セットアップ

```bash
bundle install
rails db:migrate
rails server
```

ブラウザで http://localhost:3000 を開き、サインアップしてください。
