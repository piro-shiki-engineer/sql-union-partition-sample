-- 不認定を直接集める（NULL を含めた版）
-- 区分：免除でない必修科目の履修／確かめる条件：60点未満
SELECT e.enrollment_id
FROM enrollments e
JOIN courses c ON c.course_id = e.course_id
WHERE NOT e.exempted
  AND c.course_type = '必修'
  AND (e.exam_score < 60 OR e.exam_score IS NULL)  -- 未受験も不認定

UNION

-- 区分：免除でない選択科目の履修／確かめる条件：レポート未提出
SELECT e.enrollment_id
FROM enrollments e
JOIN courses c ON c.course_id = e.course_id
WHERE NOT e.exempted
  AND c.course_type = '選択'
  AND NOT EXISTS (
    SELECT 1 FROM reports r WHERE r.enrollment_id = e.enrollment_id
  )
ORDER BY enrollment_id;
