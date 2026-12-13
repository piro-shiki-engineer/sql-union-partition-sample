CREATE TABLE students (
  student_id integer PRIMARY KEY,
  name       text    NOT NULL
);

CREATE TABLE courses (
  course_id   integer PRIMARY KEY,
  name        text    NOT NULL,
  course_type text    NOT NULL CHECK (course_type IN ('必修', '選択'))
);

CREATE TABLE enrollments (
  enrollment_id integer PRIMARY KEY,
  student_id    integer NOT NULL REFERENCES students,
  course_id     integer NOT NULL REFERENCES courses,
  exempted      boolean NOT NULL DEFAULT false,
  exam_score    integer CHECK (exam_score BETWEEN 0 AND 100)  -- 未受験なら NULL
);

CREATE TABLE reports (
  report_id     integer     PRIMARY KEY,
  enrollment_id integer     NOT NULL REFERENCES enrollments,
  submitted_at  timestamptz NOT NULL
);
