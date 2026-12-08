SELECT
source_id,
 case when number_of_people_served >= 3000
 then "high"
 when number_of_people_served between 500 and 2999
 then"medium"
 else "low"
 end as Categorization

FROM md_water_services.water_source;