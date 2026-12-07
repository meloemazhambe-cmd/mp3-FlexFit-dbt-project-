
-- Q3: How did attendance change compared with the previous attendance date?
-- Uses LAG to compare daily attendance with the prior date.

WITH daily_attendance AS (

    SELECT
        TO_DATE(check_in_datetime) AS attendance_date,
        SUM(attendance_count) AS daily_attendance

    FROM LAB_DB.FLEXFIT_DW.FACT_CLASS_ATTENDANCE

    WHERE check_in_datetime IS NOT NULL

    GROUP BY TO_DATE(check_in_datetime)

),

attendance_comparison AS (

    SELECT
        attendance_date,
        daily_attendance,

        LAG(daily_attendance) OVER (
            ORDER BY attendance_date
        ) AS previous_date_attendance

    FROM daily_attendance

)

SELECT
    attendance_date,
    daily_attendance,
    previous_date_attendance,

    daily_attendance - previous_date_attendance
        AS attendance_change

FROM attendance_comparison

ORDER BY attendance_date;
