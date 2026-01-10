{{ config(materialized='view') }}

with source as (
    select *
    from {{ source('jaffle_shop_raw', 'products') }}
),

renamed as (
    select 
        sku as pk_sku,
        name as product_name,
        type as product_type,
        price as price,
        description as description
    from
        source
),

ordered as (
    select 
        --ids
        pk_sku,
        --strings
        product_name,
        product_type,
        description,
        --numbers
        price,
        --booleans
        --timestamps
    from
        renamed
)

select * from ordered