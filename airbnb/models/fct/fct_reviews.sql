{{
    config(

        materialized='incremental',
        incremental_strategy='merge',
        unique_key='LISTING_ID'
         
    )
}}

with src_reviews as (

    select * from {{ ref('src_reviews') }}

)

select * from src_reviews
where review_text is not null
{% if is_incremental() %}
    and review_date > (select max(review_date) from {{ this }})
{% endif %}

