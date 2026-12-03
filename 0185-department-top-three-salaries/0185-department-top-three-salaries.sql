with new_table as( 

    select d.name as Department,
           emp.name as Employee,
           emp.salary as Salary,
           DENSE_RANK() OVER(partition by emp.departmentId order by emp.salary DESC) as ranking
    from Employee emp join department d on d.id = emp.departmentId
)

select Department, Employee, Salary from new_table where ranking <= 3;