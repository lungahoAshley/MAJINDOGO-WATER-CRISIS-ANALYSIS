SELECT 
* ,
case when time_in_queue <30 then "acceptable"
else"too long"
end as que_status
FROM
 md_water_services.visits
 