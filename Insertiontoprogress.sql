Insert into project_progress(address,town,province,source_id,source_type,Improvement)
SELECT 
location.address,
location.town_name as town,
location.province_name as province,
water_source.source_id,
water_source.type_of_water_source as source_type,
case
when well_pollution.results="Contaminated: Biological" then"install RO Filter"
when well_pollution.results="Contaminated: Chemical" then "install UV and RO filter"
when type_of_water_source ="river" then "Drill well"
when type_of_water_source ="shared_tap" and visits.time_in_queue >=30
then concat("install", floor(visits.time_in_queue /30), "taps nearby")
when type_of_water_source ="tap_in_home_broken" then "Diagnose Local infrastructure"
else null
end as
Improvement
from
water_source
left join
well_pollution 
on
water_source.source_id= well_pollution.source_id
inner join
visits on water_source.source_id = visits.source_id
inner join
location 
on
location.location_id=visits.location_id
/*Decision section*/
Where 
visits.visit_count =1
and
(well_pollution.results != "clean"
or type_of_water_source in ("tap_in_home_broken", "river")
or (type_of_water_source="shared_tap" and visits.time_in_queue >=30))
limit 30000