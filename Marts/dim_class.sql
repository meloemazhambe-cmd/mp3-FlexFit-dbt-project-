WITH classes AS (

    SELECT *
    FROM {{ ref('stg_classes') }}

),

dimension AS (

    SELECT
        MD5(TO_VARCHAR(class_id)) AS class_key,
        class_id,
        class_name,
        category,
        instructor_id,
        location_id,
        capacity,
        duration_min

    FROM classes

)

SELECT *
FROM dimension