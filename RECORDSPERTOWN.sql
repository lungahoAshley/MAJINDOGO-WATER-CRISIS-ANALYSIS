SELECT 
count(town_name) as records_town,
province_name,
town_name
FROM md_water_services.location
group by province_name,town_name
 order by count(town_name) desc
 