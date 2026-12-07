-- Business rule:
-- Booking, attendance, and no-show measures must match
-- the source flags in the fact table.
-- This test should return zero rows.

SELECT
    attendance_id
FROM {{ ref('fact_class_attendance') }}

WHERE booking_count !=
    CASE
        WHEN booked_flag = TRUE THEN 1
        ELSE 0
    END

   OR attendance_count !=
    CASE
        WHEN attended_flag = TRUE THEN 1
        ELSE 0
    END

   OR no_show_count !=
    CASE
        WHEN booked_flag = TRUE
         AND attended_flag = FALSE THEN 1
        ELSE 0
    END