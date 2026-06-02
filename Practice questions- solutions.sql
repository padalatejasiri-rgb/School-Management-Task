use jfs52;

SELECT first_name, last_name
FROM Students1;

SELECT *
FROM Marks
WHERE score > 80;

SELECT *
FROM Exams
ORDER BY exam_date DESC;

SELECT s.first_name,
       sub.subject_name,
       m.score
FROM Marks m
JOIN Students1 s
ON m.student_id = s.student_id
JOIN Subjects sub
ON m.subject_id = sub.subject_id;

SELECT sub.subject_name,
       AVG(m.score) AS average_score
FROM Marks m
JOIN Subjects sub
ON m.subject_id = sub.subject_id
GROUP BY sub.subject_name;

SELECT COUNT(*) AS total_marks
FROM Marks m
JOIN Students1 s
ON m.student_id = s.student_id
WHERE s.first_name='Aarav'
AND s.last_name='Sharma';

SELECT s.first_name, s.last_name
FROM Students1 s
JOIN Marks m
ON s.student_id = m.student_id
WHERE m.score = (SELECT MAX(score) FROM Marks);

SELECT e.exam_name,
       SUM(m.score) AS total_score
FROM Exams e
JOIN Marks m
ON e.exam_id = m.exam_id
GROUP BY e.exam_id, e.exam_name
HAVING SUM(m.score) > 250;

SELECT CONCAT(s.first_name,' ',s.last_name) AS student_name,
       sub.subject_name,
       m.score,
       CASE
           WHEN m.score >= 70 THEN 'Pass'
           ELSE 'Fail'
       END AS status
FROM Marks m
JOIN Students1 s
ON m.student_id = s.student_id
JOIN Subjects sub
ON m.subject_id = sub.subject_id;
