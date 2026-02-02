-- Question no 1
-- Solution 
use world;
Select c.Name as country ,
	count(ci.ID) as Total_Cities
	from country c join city ci on c.code = ci.CountryCode
    group by c.Name;
    
    
    
    
-- Question no 2
-- Answer
select Continent,
	count(country.Name) as Total_countries
    from country 
    group by Continent
    having count(country.Name)>30;




-- Question no 3
-- Solution
select Region,
	sum(country.Population) as Total_Population
    from country
    group by Region
    having sum(country.Population) > 200000000;




-- Question no 4
-- Solution
	select continent,
		avg(country.GNP) as Average_GNP
    from country
    group by Continent
    limit 5;



-- Question no 5
-- Solution 
	select c.Continent,
    count(distinct cl.Language) as Total_official_language
     from country c 
     join countrylanguage cl on c.Code = cl.CountryCode
     where cl.IsOfficial ='T'
     group by Continent;
     


-- Question no 6
-- Solution
	select Continent,
    max(GNP) as MAX_GNP, 
    min(GNP) as MIN_GNP 
    from country
	where GNP is not null
    group by Continent;
    
    
    
-- Question no 7
-- Solution
	select c.Name as Country,
    avg(ci.Population) as Average_City_population
    from city ci join country c on ci.CountryCode = c.Code
    group by c.Name 
    order by Average_City_population desc limit 1;
    
    

-- Question no 8
-- Solution
	select c.Continent as Continents,
    avg(ci.Population) as Average_City_population
    from city ci join country c on ci.CountryCode = c.Code
    group by c.Continent
    having Average_City_population>200000;
    
    
    
    
-- Question no 9
-- Solution
	select Continent,
    sum(Population) as Total_Population,
    avg(LifeExpectancy) as Average_Life_Expectancy
    from country
    Group by Continent
    order by Average_Life_Expectancy desc;
    
    
    
    
-- Question no 10
-- Solution
	select Continent,
    sum(Population) as Total_Population,
    avg(LifeExpectancy) as Average_Life_Expectancy
    from country
    Group by Continent
    having Total_Population>200000000
    order by Average_Life_Expectancy desc
    limit 3;
    
    
    
                                                          -- END OF ASSIGNMENT