with province_totals as(
select
province_name,
sum(number_of_people_served) as total_people_served
from
combined_analysis_table
group by
province_name
)
select
*
from
province_totals