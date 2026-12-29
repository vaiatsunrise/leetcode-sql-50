SELECT 
    m.employee_id, 
    m.name, 
    COUNT(e.reports_to) AS reports_count, 
    ROUND(AVG(e.age)) AS average_age
FROM Employees e
JOIN Employees m 
    ON e.reports_to = m.employee_id
GROUP BY m.employee_id, m.name
ORDER BY m.employee_id;

/* The magic happens at ON e.reports_to = m.employee_id.The database looks at an employee row in copy e.It reads the ID in their reports_to column.It jumps over to copy m and looks for the exact same ID in the employee_id column.When it finds a match, it glues those two rows together into one wide row.*/
