# sql-union-partition-sample

Qiita記事「【SQL】UNIONでの条件分岐の落とし穴：単位認定を題材に学ぶ」のサンプルコードです。

- 記事：（公開後にURLを記載）

## 動かし方

DockerでPostgreSQL 17を起動します。
初回起動時に `init/` のテーブル定義とデータが読み込まれます。

```sh
docker compose up -d
```

`queries/` のSQLを実行します。

```sh
docker compose exec db psql -U postgres -f /queries/01_naive.sql
```

片付けるときは、データごと削除します。

```sh
docker compose down -v
```

## ファイル

| ファイル | 記事での呼び方 | 内容 | 不認定として出る行 |
| --- | --- | --- | --- |
| `init/01_ddl.sql` | | テーブル定義 | |
| `init/02_dml.sql` | | 7つのテストケースのデータ | |
| `queries/01_naive.sql` | Version 1 | パッと見は良さそうなSQL（ケース3が漏れる） | 4, 6, 7 |
| `queries/02_partitioned.sql` | Version 2 | 区分で排反に書き直したSQL | 3, 4, 6, 7 |
| `queries/03_null_leak.sql` | Version 3 | 不認定を直接集め、NULLで漏れるSQL | 3, 6, 7 |
| `queries/04_null_fixed.sql` | Version 4 | Version 3にNULLの条件を足したSQL | 3, 4, 6, 7 |
| `queries/05_case.sql` | CASE版 | CASE式で書いたSQL | 3, 4, 6, 7 |
| `queries/06_case_swapped.sql` | （記事では文章のみ） | CASE式のWHENの2つ目と3つ目を入れ替えたSQL | 2, 3, 4, 6, 7 |
| `queries/07_overlap.sql` | （記事では未掲載） | Version 2から、点数のSELECTの「免除でない」を外したSQL | 3, 4, 6, 7 |

正しい判定で不認定になるのは、ケース3、4、6、7です。
