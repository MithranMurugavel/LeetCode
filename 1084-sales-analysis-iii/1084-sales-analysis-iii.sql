SELECT 
    prd.product_id,
    prd.product_name
FROM Product AS prd
JOIN Sales AS s
    ON prd.product_id = s.product_id
GROUP BY prd.product_id
HAVING 
    MIN(s.sale_date) >= '2019-01-01'
    AND MAX(s.sale_date) <= '2019-03-31';