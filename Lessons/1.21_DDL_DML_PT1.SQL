SHOW DATABASES;

use jobs_mart;

create table if not exists staging.prefered_roles(
    role_id integer primary key,
    role_name varchar);


insert into staging.prefered_roles (role_id, role_name)
values 
( 1, 'Data Engineer'),
    (2, 'Senior Data Engineer'),
    ( 3, 'Software Engineer');

select * from staging.prefered_roles;

alter table staging.prefered_roles
add column prefered_role boolean;


Update staging.prefered_roles
set prefered_role =True
where role_id=1 or role_id=2;

Update staging.prefered_roles
set prefered_role =False
where  role_id=3;

alter table staging.prefered_roles
rename to priority_role;

select * from staging.priority_role;

alter table staging.priority_role
rename column prefered_role to priority_level;

alter table staging.priority_role
alter column priority_level type integer;


update staging.priority_role
set priority_level=3
where role_id=3;

select * from staging.priority_role;