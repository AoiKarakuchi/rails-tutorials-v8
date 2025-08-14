# Rails Tutorial (Rails 8.0 対応版)

このアプリは、[Ruby on Rails チュートリアル](https://railstutorial.jp/) をベースに、教材の Rails 7.1 ではなく **最新版 Rails 8.0** を用いて構築しました。  
バージョン差異による動作不具合や非推奨機能の変更に対応し、現行バージョンで動作するよう改良しています。

---

## 📌 特徴

- **Rails 8.0** での実装（教材は Rails 7.1）
- バージョン差異によるエラー修正（Gem の更新、記法変更）
- Turbo / Hotwire の変更点に対応
- PostgreSQL を使用
- **Minitest ＋ Guard** による自動テスト実行（モデル・コントローラ・統合テスト）

---

## ライセンス

[Ruby on Rails チュートリアル](https://railstutorial.jp/)内にある
ソースコードは MIT ライセンスと Beerware ライセンスのもとで公開されています。
詳細は [LICENSE.md](LICENSE.md) をご覧ください。

---

## 🛠 使用技術

- Ruby 3.x
- Rails 8.0
- PostgreSQL
- Turbo / Hotwire
- Bootstrap 5
- Minitest
- Guard（テスト自動実行）

---

## 🚀 セットアップ方法

```bash
# リポジトリをクローン
git clone https://github.com/あなたのユーザー名/rails-tutorial-v8.git
cd rails-tutorial-v8

# 依存関係をインストール
bundle install

# データベース作成
rails db:create db:migrate

# サーバー起動
bin/dev
```
