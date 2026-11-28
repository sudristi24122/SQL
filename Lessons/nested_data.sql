--array intro 
select ['python', 'sql', 'r'] as skills;



with skills as
(select 'python' as skill
union all
select 'sql'
union all
select 'r'),
skills_array as(
select array_agg(skill) as skills
from skills
)
select skills[1] as first_skill from skills_array;


--struct
select { skill: 'python', type:'programming'} as skill_struct;

with skill_struct as (
select 
struct_pack(
    skill:='python',
    type:='programming')
    as s)
    select 
    s.skill,
    s.type
    from skill_struct;

    
with skill_table as(
select 'python' as skills,'programming' as types
union all
select 'sql','query_language'
union all
select 'r','programming')
select struct_pack(
    skill:=skills,
    type:=types)
    from skill_table;

    --arrAY OF STRUCTS

select [
    {skill:'python', type:'programming'},
    {skill:'sql', type:'query_language'}
] as skills_array_of_structs;

    
with skill_table as(
select 'python' as skills,'programming' as types
union all
select 'sql','query_language'
union all
select 'r','programming'),
 skills_array_struct as 
(
    select 
    array_agg(
    struct_pack(
        skill:=skills,
        type:=types)) array_struct
        from skill_table)
        select 
        array_struct[1].skill,
        array_struct[2].type,
        array_struct[3]
        
         from skills_array_struct;
         --json
with raw_skill_json as(
         select
         '{"skill":"python","type":"programming"}'::json as skill_json)
select struct_pack(
   skill:=json_extract_string(skill_json,'$.skill'),
      type:=json_extract_string(skill_json,'$.type') 
)
from raw_skill_json;

--json to array 
with raw_JSON AS(
select'[
    {"skill":"python","type":"programming"}
   {"skill":"sql","type":"query_language"},
      {"skill":"r","type":"programming"}
]'::JSON AS skills_json
)
select
array_agg(
 struct_pack(
   skill:=json_extract_string(e.value,'$.skill'),
      type:=json_extract_string(e.value,'$.type') 
)
order by json_extract_string(e.value,'$.skill')) as skills
from raw_json, json_each(skills_json) as e;