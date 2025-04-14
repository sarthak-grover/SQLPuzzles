There is a table courses with columns: student and class
Please list out all classes which have more than or equal to 5 students.
For example, the table:
+---------+------------+
| student | class |
+---------+------------+
| A | Math |
| B | English |
Solution
01/18/2020:
597. Friend Requests I: Overall Acceptance Rate
Description
| C | Math |
| D | Biology |
| E | Math |
| F | Computer |
| G | Math |
| H | Math |
| I | Math |
+---------+------------+
Should output:
+---------+
| class |
+---------+
| Math |
+---------+
Note:
The students should not be counted duplicate in each course.


-- Create table
CREATE TABLE students (
    student VARCHAR(10),
    class VARCHAR(50)
);

-- Insert data
INSERT INTO students (student, class) VALUES
('A', 'Math'),
('B', 'English'),
('C', 'Math'),
('D', 'Biology'),
('E', 'Math'),
('F', 'Computer'),
('G', 'Math'),
('H', 'Math'),
('I', 'Math');


SELECT class , COUNT(*) FROM students
GROUP BY class
HAVING COUNT(DISTINCT student) >= 5
