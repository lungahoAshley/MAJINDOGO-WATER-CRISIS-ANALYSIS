SELECT 
assigned_employee_id,
count(visit_count)

FROM 
md_water_services.visits
group by assigned_employee_id 
order by count(visit_count) desc
 