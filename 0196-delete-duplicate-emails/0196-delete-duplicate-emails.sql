WITH Duplicates AS (
    SELECT id,
           ROW_NUMBER() OVER (PARTITION BY email ORDER BY id ASC) AS rn
    FROM Person
)
DELETE FROM Person
WHERE id IN (SELECT id FROM Duplicates WHERE rn > 1);
