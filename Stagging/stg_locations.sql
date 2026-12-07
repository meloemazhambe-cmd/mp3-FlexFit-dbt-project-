WITH source AS (

    SELECT *
    FROM {{ source('flexfit', 'locations') }}

),

renamed AS (

    SELECT
        LOCATION_ID::NUMBER     AS location_id,
        TRIM(LOCATION_NAME)     AS location_name,
        TRIM(CITY)              AS city,
        TRIM(STATE)             AS state

    FROM source

)

SELECT *
FROM renamed