select name from sqlite_master where type='table';

select AlbumID, Title from Album;

-- select * from Employee where title='Sales Support Agent';
select country, count(employeeid) as SupportRepId 
from Employee
group by country
order by SupportRepId desc
limit 5;

select * from Employee where title='Sales Support Agent';

select Title from Album where title like '%disc 1%';


select name from Artist order by name desc;

-- select name from artist where name like santana
select ArtistId from Artist where name like '%Santana%';


-- join customer and employee tables to get the company and country of customers whose support representative is a Sales Support Agent
select c.Company, c.Country 
from customer c
join employee e on c.SupportRepId = e.EmployeeId
where e.Title = 'Sales Support Agent';

