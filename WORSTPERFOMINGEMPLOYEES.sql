SELECT
 Count(visit_count) as total_visits,
assigned_employee_id

FROM 
md_water_services.visits
group by assigned_employee_id order by count(visit_count)asc