WITH source AS (

    SELECT *
    FROM {{ source('flexfit', 'instructors') }}

),

renamed AS (

    SELECT
        INSTRUCTOR_ID::NUMBER       AS instructor_id,
        TRIM(INSTRUCTOR_NAME)       AS instructor_name,
        TRIM(SPECIALTY)             AS specialty,
        HIRE_DATE::DATE             AS hire_date

    FROM source

)

SELECT *
FROM renamed