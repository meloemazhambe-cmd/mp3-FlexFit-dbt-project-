WITH source AS (

    SELECT *
    FROM {{ source('flexfit', 'attendance') }}

),

renamed AS (

    SELECT
        ATTENDANCE_ID::NUMBER           AS attendance_id,
        MEMBER_ID::NUMBER               AS member_id,
        CLASS_ID::NUMBER                AS class_id,
        CHECK_IN_DATETIME::TIMESTAMP_NTZ AS check_in_datetime,
        BOOKED_FLAG::BOOLEAN             AS booked_flag,
        ATTENDED_FLAG::BOOLEAN           AS attended_flag

    FROM source

)

SELECT *
FROM renamed