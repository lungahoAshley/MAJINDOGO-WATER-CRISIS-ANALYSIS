create view combined_analysis_table as

SELECT 
location.province_name,
location.town_name,
water_source.type_of_water_source,
water_source.number_of_people_served,
location.location_type,
visits.time_in_queue,
well_pollution.results
 FROM 
 visits
 left join
 well_pollution
 on
 well_pollution.source_id=visits.source_id
 inner join
 location
 on visits.location_id = location.location_id
 left join
 water_source
 on 
 water_source.source_id = visits.source_id
 where visit_count =1

