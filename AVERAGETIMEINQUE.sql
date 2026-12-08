SELECT 
Dayname(time_of_record) as day_of_the_week,

round (avg (nullif(time_in_queue,0)) )as avg_time_in_que

FROM
 md_water_services.visits
 group by Dayname(time_of_record) 