{{ config(materialized='table', database='hr_layers', schema='bronze_layer') }}
with hr_fact as (


select 
ifnull(a.employeenumber,0),
ifnull(a.AGE,0),
ifnull(a.EDUCATION,0),
ifnull(b.Department_id,0),
ifnull(a.ATTRITION,'NA'),
ifnull(g.BUSINESSTRAVEL_ID,0),
ifnull(a.DAILYRATE,0),
ifnull(a.DISTANCEFROMHOME,0),
ifnull(c.educationfield_id,0),
ifnull(a.EMPLOYEECOUNT,0),
ifnull(a.ENVIRONMENTSATISFACTION,0),
ifnull(e.gender_id,0),
ifnull(a.HOURLYRATE,0),
ifnull(a.JOBINVOLVEMENT,0),
ifnull(a.JOBLEVEL,0),
ifnull(d.jobrole_id,0),
ifnull(a.JOBSATISFACTION,0),
ifnull(f.maritalstatus_id,0),
ifnull(a.MONTHLYINCOME,0),
ifnull(a.MONTHLYRATE,0),
ifnull(a.NUMCOMPANIESWORKED,0),
ifnull(a.OVER18,'NA'),
ifnull(a.OVERTIME,'NA'),
ifnull(a.PERCENTSALARYHIKE,0),
ifnull(a.PERFORMANCERATING,0),
ifnull(a.RELATIONSHIPSATISFACTION,0),
ifnull(a.STANDARDHOURS,0),
ifnull(a.STOCKOPTIONLEVEL,0),
ifnull(a.TOTALWORKINGYEARS,0),
ifnull(a.TRAININGTIMESLASTYEAR,0),
ifnull(a.WORKLIFEBALANCE,0),
ifnull(a.YEARSATCOMPANY,0),	
ifnull(a.YEARSINCURRENTROLE,0),
ifnull(a.YEARSSINCELASTPROMOTION,0),
ifnull(a.YEARSWITHCURRMANAGER,0)
 from {{source('hr','raw_hr')}} a
left join {{ref('dim_department')}} b
on a.department=b.department_name
left join {{ref('dim_educationfield')}} c
on a.educationfield=c.educationfield_name
left join {{ref('dim_jobrole')}} d
on a.jobrole=d.jobrole_name
left join {{ref('dim_gender')}} e
on a.gender=e.gender_name
left join {{ref('dim_maritalstatus')}} f
on a.maritalstatus=f.maritalstatus_name
left join {{ref('dim_businesstravel')}} g
on a.businesstravel=g.businesstravel_name
)
select * from hr_fact














