with source as (

    select * from {{ source('raw', 'raw_reviews') }}

),

renamed as (

    select
        "listing_id",
        "id"            as review_id,
        "date"          as review_date,
        "reviewer_id",
        "reviewer_name",
        "comments"
    from source

)

select * from renamed