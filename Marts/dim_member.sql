WITH members AS (

    SELECT *
    FROM {{ ref('stg_members') }}

),

dimension AS (

    SELECT
        MD5(TO_VARCHAR(member_id)) AS member_key,
        member_id,
        first_name,
        last_name,
        email,
        home_location_id,
        membership_tier,
        birth_year,
        join_date

    FROM members

)

SELECT *
FROM dimension