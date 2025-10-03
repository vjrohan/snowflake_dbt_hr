{{ config(materialized='table', database='hr_layers', schema='bronze_layer') }}
with gender_dimension as (

select distinct ifnull(gender,'NA') as gender from {{source('hr','raw_hr')}}


)

select row_number() over( order by gender) as gender_id, gender as gender_name from gender_dimension

