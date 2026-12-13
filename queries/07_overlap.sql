-- 排反版から、点数のSELECTの「免除でない」を外した版（免除のSELECTと重なるが、結果は排反版と同じ）
WITH certified AS (
  -- 区分：免除の履修／確かめる条件：なし
  SELECT e.enrollment_id
  FROM enrollments e
  WHERE e.exempted

  UNION

  -- 区分：免除でない必修科目の履修／確かめる条件：60点以上
  SELECT e.enrollment_id
  FROM enrollments e
  JOIN courses c ON c.course_id = e.course_id
  WHERE c.course_type = '必修'
    AND e.exam_score >= 60

  UNION

  -- 区分：免除でない選択科目の履修／確かめる条件：レポート提出あり
  SELECT e.enrollment_id
  FROM enrollments e
  JOIN courses c ON c.course_id = e.course_id
  WHERE NOT e.exempted
    AND c.course_type = '選択'
    AND EXISTS (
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
