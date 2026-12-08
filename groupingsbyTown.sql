with town_totals as(
select
province_name,town_name,
sum(number_of_people_served) as total_people_served
from
combined_analysis_table
group by
province_name,town_name
)
select
 combined_analysis_table.province_name, 
 combined_analysis_table.town_name,
 round((sum(case when type_of_water_source= "river"
 then number_of_people_served else 0 end)*100.0/ town_totals.total_people_served),0) as river,
 round((sum(case when type_of_water_source= "shared_tap"
 then number_of_people_served else 0 end)*100.0/town_totals.total_people_served),0) as shared_tap,
 round((sum(case when type_of_water_source= "tap_in_home"
 then number_of_people_served else 0 end)* 100.0/ town_totals.total_people_served),0) as tap_in_home,
 round((sum(case when type_of_water_source= "tap_in_home_broken"
 then number_of_people_served else 0 end)*100.0/ town_totals.total_people_served),0) as tap_in_home_broken,
 round((sum(case when type_of_water_source= "well"
 then number_of_people_served else 0 end)*100.0/town_totals.total_people_served),0) as well
 
 from
 combined_analysis_table
 join
 town_totals
  on
   combined_analysis_table.province_name= town_totals.province_name
   and
   combined_analysis_table.town_name= town_totals.town_name
   group by
     combined_analysis_table. province_name, combined_analysis_table.town_name
    order by
     combined_analysis_table.town_name;
    