{{ config(materialized='view') }}

with source as (
    select *
    from {{ source('jaffle_shop_raw', 'stores') }}
),

renamed as (
    select 
        id as pk_store_id,
        name as store_name,
        opened_at as timestamp_opened,
        tax_rate
    from
        source
),

ordered as (
    select 
        --ids
        pk_store_id,
        --strings
        store_name,
        --numbers
        tax_rate,
        --booleans
        --timestamps
        timestamp_opened
    from
        renamed
)

select * from ordered