-- Run 01_setup_demo.sql first. These validation queries are READ-ONLY.
USE qa_portfolio_demo;

-- Q1: Confirm a student's email matches submitted profile data.
SELECT student_id, student_name, email FROM students WHERE student_id = 1;

-- Q2: Verify requirement 101 belongs to student 1 and is Completed.
SELECT r.requirement_id, s.student_name, r.requirement_name, r.status
FROM student_requirements r
JOIN students s ON s.student_id = r.student_id
WHERE r.requirement_id = 101;

-- Q3: Check pending requirements (expect IDs 102 and 105).
SELECT requirement_id, student_id, status
FROM student_requirements
WHERE status = 'Pending'
ORDER BY requirement_id;

-- Q4: Counts by status (Completed=2, In Progress=1, Pending=2).
SELECT status, COUNT(*) AS total
FROM student_requirements
GROUP BY status
ORDER BY status;

-- Q5: Find students with more than one requirement (1 and 2).
SELECT student_id, COUNT(*) AS requirement_count
FROM student_requirements
GROUP BY student_id
HAVING COUNT(*) > 1
ORDER BY student_id;

-- Q6: Find missing scores, including non-completed requirements.
SELECT requirement_id, status FROM student_requirements
WHERE score IS NULL ORDER BY requirement_id;

-- Q7: Verify average scores only for completed requirements (91.5).
SELECT AVG(score) AS completed_average
FROM student_requirements
WHERE status = 'Completed';

-- Q8: Label status for reporting without modifying records.
SELECT requirement_id,
  CASE WHEN status = 'Completed' THEN 'Done'
       WHEN status = 'Pending' THEN 'Not Started'
       ELSE 'Working' END AS display_status
FROM student_requirements
ORDER BY requirement_id;

-- Q9: Use a subquery to find all requirements for active students.
SELECT requirement_id, student_id, status
FROM student_requirements
WHERE student_id IN (SELECT student_id FROM students WHERE active = TRUE)
ORDER BY requirement_id;

-- Q10: Check whether any requirement points to a nonexistent student (expect 0).
SELECT COUNT(*) AS orphan_count
FROM student_requirements r
LEFT JOIN students s ON s.student_id = r.student_id
WHERE s.student_id IS NULL;
