# Write your MySQL query statement below
SELECT s.name
FROM salesPerson s
where sales_id NOT IN (
    select o.sales_id
    FROM Orders o
    JOIN Company c
        on o.com_id = c.com_id
    WHERE c.name = 'RED'
)