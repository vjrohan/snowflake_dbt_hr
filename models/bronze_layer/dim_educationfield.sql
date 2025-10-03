{{ config(materialized='table', database='hr_layers', schema='bronze_layer') }}
with educationfield_dimension as (

select distinct ifnull(educationfield,'NA') as educationfield from {{source('hr','raw_hr')}}

)

select row_number() over( order by educationfield) as educationfield_id, educationfield as educationfield_name from educationfield_dimension

