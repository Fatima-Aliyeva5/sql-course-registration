-- Q1: Bütün tələbələri ada görə sırala (A → Z).
SELECT student_id, student_name, student_email
FROM students
ORDER BY student_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstər.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4;

-- Q3: Adı 'A' hərfi ilə başlayan tələbələri tap.
SELECT student_id, student_name
FROM students
WHERE student_name LIKE 'A%';

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstər.
SELECT s.student_name, c.course_title, e.semester, e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_code = c.course_code;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstər.
SELECT c.course_code, c.course_title, i.instructor_name, d.dept_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id
JOIN departments d ON c.dept_id = d.dept_id;

-- Q6: Hər kursdakı tələbələrin sayını göstər (0 tələbəsi olan kurslar da daxil).
SELECT c.course_code, c.course_title, COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.course_title;

-- Q7: Hər kursun orta qiymətini göstər (yalnız ən azı 3 tələbəsi olan kurslar).
SELECT c.course_code, c.course_title, ROUND(AVG(e.grade), 1) AS avg_grade
FROM courses c
JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(DISTINCT e.student_id) >= 3;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tap.
SELECT s.student_id, s.student_name, COUNT(*) AS course_count
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.student_name
HAVING COUNT(*) > 3;

-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tap.
SELECT s.student_id, s.student_name, ROUND(AVG(e.grade), 1) AS avg_grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments);

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstər.
SELECT s.student_id, s.student_name, SUM(c.credits) AS total_credits
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_code = c.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.student_name
ORDER BY total_credits DESC;

-- Q11: UPDATE: qiymət səhv daxil edilib, S202 tələbəsinin CS310 kursundakı qiymətini 58-dən 68-ə dəyiş.
UPDATE enrollments
SET grade = 68
WHERE student_id = 'S202'
  AND course_code = 'CS310'
  AND semester = 'Payız 2026';

-- Q11 yoxlama: dəyişən qiyməti göstər.
SELECT student_id, course_code, semester, grade
FROM enrollments
WHERE student_id = 'S202' AND course_code = 'CS310';

-- Q12: DELETE: S214 tələbəsi Yaz 2026 semestrində ECON110 kursundan çıxır, həmin qeydiyyatı sil.
DELETE FROM enrollments
WHERE student_id = 'S214'
  AND course_code = 'ECON110'
  AND semester = 'Yaz 2026';

-- Q12 yoxlama: S214 tələbəsinin qalan qeydiyyatlarını göstər.
SELECT student_id, course_code, semester, grade
FROM enrollments
WHERE student_id = 'S214';
