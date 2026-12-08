with movieanalysis as (SELECT 
genres.genre_name,
genremap.movie_id,
movies.title
FROM tmdb.genres
left join
genremap
on
genremap.genre_id =genres.genre_id
left join
movies
on
genremap.movie_id=movies.movie_id)
select
genre_name,title
from
movieanalysis
where
title like"the_%royal_t%"