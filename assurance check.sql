

with incorrect_records as (SELECT 
   auditor_report.location_id as audit_location,
  auditor_report.true_water_source_score as audited_score,
  visits.location_id as visit_location,
  visits.record_id,
  water_quality.subjective_quality_score,
  employee.employee_name,
  auditor_report.statements as statements
FROM auditor_report
left join 
  visits 
  on 
  auditor_report.location_id = visits.location_id
  left join
  water_quality
  on
  water_quality.record_id=visits.record_id
  left join
  employee
  on
  employee.assigned_employee_id=visits.assigned_employee_id
  
  where 
  visits.visit_count=1
  and true_water_source_score != subjective_quality_score
  ),
  
  error_count as (select
  employee_name,
  count(employee_name) as number_of_mistakes
  
  from
  incorrect_records
  group by employee_name order by count(employee_name) desc)
  
  , suspect_list as (select 
  number_of_mistakes,
  employee_name
  from
  error_count
  where
  number_of_mistakes >(
  select
  avg(number_of_mistakes)
  from
  error_count)
  )
  select
  employee_name,audit_location,statements from incorrect_records
 where 
 employee_name not in ( 
 select employee_name 
 from
 suspect_list
 ) and statements like "%cash%"