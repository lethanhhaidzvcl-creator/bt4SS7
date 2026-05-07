WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments
    WHERE course_id IS NOT NULL
);

-- cách 2

SELECT * FROM Courses c

WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e
    WHERE e.course_id = c.id
);