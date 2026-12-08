SELECT 
location.province_name,
location.town_name,
visits.visit_count,
visits.location_id,
water_source.type_of_water_source,
water_source.number_of_people_served
 FROM 
 visits
 inner join
 location
 on visits.location_id = location.location_id
 left join
 water_source
 on 
 water_source.source_id = visits.source_id

