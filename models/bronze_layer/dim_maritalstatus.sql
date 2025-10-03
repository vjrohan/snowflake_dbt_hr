{{ config(materialized='table', database='hr_layers', schema='bronze_layer') }}
with maritalstatus_dimension as (

select distinct ifnull(maritalstatus,'NA') as maritalstatus from {{source('hr','raw_hr')}}


)

select row_number() over( order by maritalstatus) as maritalstatus_id, maritalstatus as maritalstatus_name from maritalstatus_dimension

