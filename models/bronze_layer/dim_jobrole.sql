{{ config(materialized='table', database='hr_layers', schema='bronze_layer') }}
with jobrole_dimension as (

select distinct ifnull(jobrole,'NA') as jobrole from {{source('hr','raw_hr')}}


)

select row_number() over( order by jobrole) as jobrole_id, jobrole as jobrole_name from jobrole_dimension

