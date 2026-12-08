SELECT 

date(min(time_of_record)) as first_day,
date(max(time_of_record)) as last_day,
datediff("2023-07-14","2021-01-01") as days_taken

FROM

 md_water_services.visits;