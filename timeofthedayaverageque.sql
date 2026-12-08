SELECT 
     
time_format(time(time_of_record), "%h:00") as hour_of_the_day,
round (avg (nullif(time_in_queue,0)) )  as avg_time_in_que

FROM
 md_water_services.visits
 group by time_format(time(time_of_record), "%h:00")