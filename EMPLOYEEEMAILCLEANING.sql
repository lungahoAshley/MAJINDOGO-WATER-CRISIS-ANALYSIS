set sql_safe_updates =0;
update
employee
set email= concat(lower(replace(employee_name,'','.') ), "@ndogowater.gov");
select
email
from employee
commit

