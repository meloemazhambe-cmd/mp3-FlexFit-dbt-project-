WITH source AS (

    SELECT *
    FROM {{ source('flexfit', 'members') }}

),

renamed AS (

    SELECT
        MEMBER_ID::NUMBER          AS member_id,
        TRIM(FIRST_NAME)           AS first_name,
        TRIM(LAST_NAME)            AS last_name,
        LOWER(TRIM(EMAIL))         AS email,
        HOME_LOCATION_ID::NUMBER   AS home_location_id,
        TRIM(MEMBERSHIP_TIER)      AS membership_tier,
        BIRTH_YEAR::NUMBER         AS birth_year,
        JOIN_DATE::DATE            AS join_date

    FROM source

)

SELECT *
FROM renamed