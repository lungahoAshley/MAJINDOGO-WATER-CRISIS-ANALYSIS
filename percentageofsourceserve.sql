SELECT 
type_of_water_source,
 SUM(number_of_people_served) as total_people_serve,
count(type_of_water_source) as number_of_soutces_available,
 round(sum(number_of_people_served)/27628140*100,0) as total_people_pop
FROM 
md_water_services.water_source
group by type_of_water_source  order by sum(number_of_people_served)desc
