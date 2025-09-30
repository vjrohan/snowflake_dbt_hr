{{ config(materialized='table') }}
with department_dimension as (

select distinct department from {{source('hr','raw_hr')}}


)

select row_number() over( order by department) as department_id, department as department_name from department_dimension

