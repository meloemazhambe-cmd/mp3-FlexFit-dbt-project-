
-- Q1: Which FlexFit classes have the highest attendance?
-- Rank classes by total attendance, from highest to lowest.

WITH class_attendance AS (
    SELECT
        class_id,
        SUM(attendance_count) AS total_attendance
    FROM LAB_DB.FLEXFIT_STG.fact_class_attendance
    GROUP BY class_id
)

SELECT
    class_id,
    total_attendance,
    RANK() OVER (
        ORDER BY total_attendance DESC
    ) AS attendance_rank
FROM class_attendance
ORDER BY attendance_rank, class_id;
