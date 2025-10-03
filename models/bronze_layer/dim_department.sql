{{ config(materialized='table', database='hr_layers', schema='bronze_layer') }}
with department_dimension as (

select distinct ifnull(department,'NA') as department from {{source('hr','raw_hr')}}


)

select row_number() over( order by department) as department_id, department as department_name from department_dimension

