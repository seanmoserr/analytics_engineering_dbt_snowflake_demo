{{ config(materialized='view') }}

with source as (
    select *
    from {{ source('jaffle_shop_raw', 'supplies') }}
),

renamed as (
    select 
        id as pk_supply_id,
        name as supply_name,
        cost as supply_cost,
        perishable as is_perishable,
        sku as supply_sku
    from
        source
),

ordered as (
    select 
        --ids
        pk_supply_id,
        --strings
        supply_name,
        supply_sku,
        --numbers
        supply_cost,
        --booleans
        is_perishable
        --timestamps
    from
        renamed
)

select * from ordered