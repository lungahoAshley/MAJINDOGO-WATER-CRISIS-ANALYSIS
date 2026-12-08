set sql_safe_updates =0;
update well_pollution
set results="Contaminated: Chemical"
where results in("clean")
and biological > 0.01
