WITH attendance AS (

    SELECT *
    FROM {{ ref('int_class_attendance_enriched') }}

),

fact AS (

    SELECT
        attendance_id,

        MD5(TO_VARCHAR(member_id)) AS member_key,
        MD5(TO_VARCHAR(class_id)) AS class_key,

        member_id,
        class_id,
        instructor_id,
        location_id,

        check_in_datetime,
        booked_flag,
        attended_flag,

        CASE
            WHEN booked_flag = TRUE THEN 1
            ELSE 0
        END AS booking_count,

        CASE
            WHEN attended_flag = TRUE THEN 1
            ELSE 0
        END AS attendance_count,

        CASE
            WHEN booked_flag = TRUE
             AND attended_flag = TRUE THEN 1
            ELSE 0
        END AS booked_attendance_count,

        CASE
            WHEN booked_flag = TRUE
             AND attended_flag = FALSE THEN 1
            ELSE 0
        END AS no_show_count,

        duration_min,
        capacity

    FROM attendance

)

SELECT *
FROM fact