WITH attendance AS (

    SELECT *
    FROM {{ ref('stg_attendance') }}

),

classes AS (

    SELECT *
    FROM {{ ref('stg_classes') }}

),

members AS (

    SELECT *
    FROM {{ ref('stg_members') }}

),

instructors AS (

    SELECT *
    FROM {{ ref('stg_instructors') }}

),

locations AS (

    SELECT *
    FROM {{ ref('stg_locations') }}

),

joined AS (

    SELECT
        a.attendance_id,
        a.member_id,
        a.class_id,
        a.check_in_datetime,
        a.booked_flag,
        a.attended_flag,

        m.first_name,
        m.last_name,
        m.membership_tier,
        m.home_location_id,

        c.class_name,
        c.category,
        c.instructor_id,
        c.location_id,
        c.capacity,
        c.duration_min,

        i.instructor_name,
        i.specialty,

        l.location_name,
        l.city,
        l.state

    FROM attendance a

    LEFT JOIN classes c
        ON a.class_id = c.class_id

    LEFT JOIN members m
        ON a.member_id = m.member_id

    LEFT JOIN instructors i
        ON c.instructor_id = i.instructor_id

    LEFT JOIN locations l
        ON c.location_id = l.location_id

)

SELECT *
FROM joined