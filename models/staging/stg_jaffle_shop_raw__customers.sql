{{ config(materialized='view') }}

with source as (
    select *
    from {{ source('jaffle_shop_raw', 'customers') }}
),

renamed as (
    select 
        id as pk_customer_id,
        name as customer_name
    from
        source
),

ordered as (
    select 
        --ids
        pk_customer_id,
        --strings
        customer_name
        --numbers
        --booleans
        --timestamps
    from
        renamed
)

select * from ordered