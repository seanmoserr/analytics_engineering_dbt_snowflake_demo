{{ config(materialized='view') }}

with source as (
    select *
    from {{ source('jaffle_shop_raw', 'items') }}
),

renamed as (
    select 
        id as pk_order_item_id,
        order_id as fk_order_id,
        sku as fk_sku
    from
        source
),

ordered as (
    select 
        --ids
        pk_order_item_id,
        fk_order_id,
        fk_sku
        --strings
        --numbers
        --booleans
        --timestamps
    from
        renamed
)

select * from ordered