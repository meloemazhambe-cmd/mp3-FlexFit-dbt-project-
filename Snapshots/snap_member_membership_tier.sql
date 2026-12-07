{% snapshot snap_member_membership_tier %}

{{
    config(
        target_schema='FLEXFIT_SNAPSHOTS',
        unique_key='member_id',
        strategy='check',
        check_cols=['membership_tier']
    )
}}

SELECT
    member_id,
    membership_tier,
    join_date
FROM {{ ref('stg_members') }}

{% endsnapshot %}