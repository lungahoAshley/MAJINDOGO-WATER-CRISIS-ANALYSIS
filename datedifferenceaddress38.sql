SELECT
max(time_of_record)as maximumdate,
min(time_of_record) as minimum,
datediff("2021-01-13", "2021-01-06" ) as difference


 FROM md_water_services.visits
WHERE
location_id="AkRu04611"

