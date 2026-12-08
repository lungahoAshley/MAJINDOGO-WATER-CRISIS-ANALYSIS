with genres_analysis as (SELECT 
 movies.popularity,
genres.genre_name,
genremap.movie_id,
productioncompanymap.production_company_id,
productioncompanies.production_company_name
FROM tmdb.movies
left join
genremap
on
movies.movie_id = genremap.movie_id
left join
genres
on
genres.genre_id=genremap.genre_id

left join
productioncompanymap 
on
movies.movie_id=productioncompanymap.movie_id
left join
productioncompanies
on
productioncompanymap.production_company_id=productioncompanies.production_company_id

)

select
avg(popularity) as popilarity_average,production_company_name
from
genres_analysis
group by 
production_company_name
order by avg(popularity)desc,production_company_name
