
-- Q2: How does FlexFit attendance accumulate by day?
-- Calculate daily attendance and a cumulative running total.

WITH daily_attendance AS (

    SELECT
        TO_DATE(check_in_datetime) AS attendance_date,
        SUM(attendance_count) AS daily_attendance

    FROM LAB_DB.FLEXFIT_DW.FACT_CLASS_ATTENDANCE

    WHERE check_in_datetime IS NOT NULL

    GROUP BY TO_DATE(check_in_datetime)

)

SELECT
    attendance_date,
    daily_attendance,

    SUM(daily_attendance) OVER (
        ORDER BY attendance_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_attendance

FROM daily_attendance

ORDER BY attendance_date;
