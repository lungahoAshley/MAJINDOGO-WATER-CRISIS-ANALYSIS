SELECT
type_of_water_source,
sum(number_of_people_served) as total_people_served,
 row_number ()over (order  by  sum(number_of_people_served)desc) as rankings

FROM
 md_water_services.water_source
 group by type_of_water_source
