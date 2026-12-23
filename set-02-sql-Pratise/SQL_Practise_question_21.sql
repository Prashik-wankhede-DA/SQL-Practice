
SELECT
    t.nameDest
FROM transactions AS t
WHERE t.type = 'TRANSFER'
AND EXISTS (
    SELECT 1
    FROM transactions AS s
    WHERE s.nameDest = t.nameDest
      AND s.type = 'TRANSFER'
    GROUP BY s.nameDest
    HAVING COUNT(*) > 3
)
GROUP BY t.nameDest
ORDER BY t.nameDest ASC
LIMIT 50;
