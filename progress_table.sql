create table project_progress(
project_id serial primary key,
source_id varchar(20) not null references water_source (source_id) on delete cascade on update cascade,
/* each sources that we want to improve shiuld exist and shoule refer to the source table*/
address varchar(50),
town varchar(50),
province varchar(30),
source_type varchar (50),
improvement varchar(50),
source_status varchar(50) default "Backlog" check (source_status in ("Backlog","in progress","complete")),
/* to limit such progress into 3 options*/
Date_of_completion date

 )