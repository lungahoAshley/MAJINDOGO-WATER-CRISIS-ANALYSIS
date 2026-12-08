alter table md_water_services.visits
add column que_status varchar(20)
generated always as(
case
when time_in_queue <30 then "acceptable"
else "too long"
end) stored