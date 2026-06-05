CREATE TABLE Submissions (
sub_id INT,
parent_id INT
);
INSERT INTO Submissions (sub_id, parent_id) VALUES
(1, NULL),
(2, NULL),
(1, NULL),
(12, NULL),
(3, 1),
(5, 2),
(3, 1),
(4, 1),
(9, 1),
(10, 2),
(6, 7);

SELECT 
    p.sub_id AS post_id, COUNT(DISTINCT c.sub_id) as number_of_comments
FROM ( SELECT DISTINCT sub_id FROM Submissions 
    WHERE parent_id IS NULL
) as p
LEFT JOIN 
Submissions c 
ON p.sub_id = c.parent_id
GROUP BY p.sub_id
ORDER BY post_id ASC;