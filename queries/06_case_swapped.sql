-- CASE式版の2つ目と3つ目のWHENを入れ替えた版（順番に依存するので、ケース2も不認定になる）
SELECT enrollment_id, student, course
FROM (
  SELECT e.enrollment_id, s.name AS student, c.name AS course,
    CASE
      WHEN e.exempted                                       THEN '認定'
      WHEN c.course_type = '必修'                           THEN '不認定'
      WHEN c.course_type = '必修' AND e.exam_score >= 60    THEN '認定'
      WHEN EXISTS (
             SELECT 1 FROM reports r WHERE r.enrollment_id = e.enrollment_id
           )                                                THEN '認定'
      ELSE '不認定'
    END AS judgement
  FROM enrollments e
  JOIN students s ON s.student_id = e.student_id
  JOIN courses  c ON c.course_id  = e.course_id
) t
WHERE judgement = '不認定'
ORDER BY enrollment_id;
