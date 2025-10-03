{{ config(materialized='table', database='hr_layers', schema='bronze_layer') }}
with businesstravel_dimension as (

select distinct ifnull(businesstravel,'NA') as businesstravel from {{source('hr','raw_hr')}}


)

select row_number() over( order by businesstravel) as businesstravel_id, businesstravel as businesstravel_name from businesstravel_dimension

