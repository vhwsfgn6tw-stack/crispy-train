create table speed_tests(
 id bigint generated always as identity primary key,
 created_at timestamptz not null default now(),
 operator text not null check(operator in('Jazz','Zong','Ufone','Telenor')),
 city text not null check(length(city)<40),
 connection text not null check(connection in('Mobile data','Wi-Fi')),
 down numeric not null check(down>0 and down<2000),
 up numeric not null check(up>0 and up<1000),
 ping int not null check(ping between 1 and 5000),
 jitter int not null check(jitter between 0 and 5000),
 device uuid not null);
alter table speed_tests enable row level security;
create policy add_only on speed_tests for insert to anon with check(true);
revoke insert on speed_tests from anon;
grant insert(operator,city,connection,down,up,ping,jitter,device) on speed_tests to anon;
create view performance as select city,operator,count(*) tests,count(distinct device) devices,
 round(percentile_cont(0.5) within group(order by down)::numeric,1) down,
 round(percentile_cont(0.5) within group(order by up)::numeric,1) up,
 round(percentile_cont(0.5) within group(order by ping)::numeric) ping
 from speed_tests where connection='Mobile data' and created_at>now()-interval '90 days'
 group by city,operator;
grant select on performance to anon;
