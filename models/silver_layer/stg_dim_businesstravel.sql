{{ config(materialized='table', database='hr_layers', schema='silver_layer') }}

select * from  {{ref("dim_businesstravel")}}

