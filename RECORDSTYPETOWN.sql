SELECT
location_type,
count(location_type) as num_sources

FROM md_water_services.location
group by location_type