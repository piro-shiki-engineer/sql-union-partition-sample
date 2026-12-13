# sql-union-partition-sample

Qiita記事「【SQL】UNIONは上から判定されないので、場合分けは区分で排反に書こう」のサンプルコードです。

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

| ファイル | 内容 | 不認定として出る行 |
| --- | --- | --- |
| `init/01_ddl.sql` | テーブル定義 | |
| `init/02_dml.sql` | 7つのケースのデータ | |
| `queries/01_naive.sql` | 一見正しい版（ケース3が漏れる） | 4, 6, 7 |
| `queries/02_partitioned.sql` | 区分で排反に書いた版 | 3, 4, 6, 7 |
| `queries/03_null_leak.sql` | 不認定を直接集め、NULLで漏れる版 | 3, 6, 7 |
| `queries/04_null_fixed.sql` | NULLを含めた版 | 3, 4, 6, 7 |
| `queries/05_case.sql` | CASE式版 | 3, 4, 6, 7 |
| `queries/06_case_swapped.sql` | CASE式のWHENを入れ替えた版 | 2, 3, 4, 6, 7 |
| `queries/07_overlap.sql` | 免除のSELECTと重ねた版 | 3, 4, 6, 7 |

正しい判定で不認定になるのは、ケース3、4、6、7です。
