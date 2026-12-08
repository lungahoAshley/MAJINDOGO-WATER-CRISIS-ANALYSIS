SELECT 
province_name,
town_name,
round(tap_in_home_broken/(tap_in_home_broken+tap_in_home)*100,0) as percent_of_broken_taps
FROM 
md_water_services.town_aggregated_water_access
order by percent_of_broken_taps desc