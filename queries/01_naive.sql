-- 認定になる履修を集め、それ以外を不認定として抽出する
WITH certified AS (
  -- 免除
  SELECT e.enrollment_id
  FROM enrollments e
  WHERE e.exempted

  UNION

  -- 必修：60点以上
  SELECT e.enrollment_id
  FROM enrollments e
  JOIN courses c ON c.course_id = e.course_id
  WHERE c.course_type = '必修'
    AND e.exam_score >= 60

  UNION

  -- 選択：レポート提出あり（必修は上で判定済みのつもり）
  SELECT e.enrollment_id
  FROM enrollments e
  WHERE EXISTS (
    SELECT 1 FROM reports r WHERE r.enrollment_id = e.enrollment_id
  )
)
SELECT e.enrollment_id, s.name AS student, c.name AS course
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses  c ON c.course_id  = e.course_id
WHERE NOT EXISTS (
  SELECT 1 FROM certified ce WHERE ce.enrollment_id = e.enrollment_id
)
ORDER BY e.enrollment_id;
