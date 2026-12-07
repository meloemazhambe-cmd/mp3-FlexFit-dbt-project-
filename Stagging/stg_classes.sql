WITH source AS (

    SELECT *
    FROM {{ source('flexfit', 'classes') }}

),

renamed AS (

    SELECT
        CLASS_ID::NUMBER        AS class_id,
        TRIM(CLASS_NAME)        AS class_name,
        TRIM(CATEGORY)          AS category,
        INSTRUCTOR_ID::NUMBER   AS instructor_id,
        LOCATION_ID::NUMBER     AS location_id,
        CAPACITY::NUMBER        AS capacity,
        DURATION_MIN::NUMBER    AS duration_min

    FROM source

)

SELECT *
FROM renamed