1============

SELECT 
    p.product_name,
    s.`year`,
    s.price
FROM Sales s
JOIN Product p
ON s.product_id = p.product_id;



2=============

select
    v.customer_id,
    count(v.visit_id) as count_no_trans
from  Visits v
left join Transactions t
on v.visit_id = t.visit_id
where t.transaction_id is null
group by v.customer_id;


3==============

SELECT 
    eu.unique_id,
    e.name
FROM Employees e
LEFT JOIN EmployeeUNI eu
    ON e.id = eu.id;


4================

SELECT w1.id
FROM Weather w1
JOIN Weather w2
    ON DATEDIFF(w1.recordDate, w2.recordDate) = 1
WHERE w1.temperature > w2.temperature;
