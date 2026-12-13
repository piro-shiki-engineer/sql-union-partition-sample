INSERT INTO students VALUES
  (1, '佐藤'), (2, '鈴木'), (3, '高橋'), (4, '田中'),
  (5, '伊藤'), (6, '渡辺'), (7, '山本');

INSERT INTO courses VALUES
  (1, 'データベース論', '必修'),
  (2, '映画論',         '選択');

-- enrollment_id をケース番号にそろえる
INSERT INTO enrollments VALUES
  (1, 1, 1, true,  NULL),
  (2, 2, 1, false, 72),
  (3, 3, 1, false, 40),
  (4, 4, 1, false, NULL),
  (5, 5, 2, false, NULL),
  (6, 6, 2, false, 85),
  (7, 7, 2, false, NULL);

INSERT INTO reports VALUES
  (1, 3, '2026-07-20 10:00+09'),
  (2, 5, '2026-07-21 10:00+09');
