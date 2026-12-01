# Write your MySQL query statement below

select emp1.name as Employee from Employee as emp1 join Employee as emp2 ON emp2.id = emp1.managerId WHERE emp1.salary > emp2.salary