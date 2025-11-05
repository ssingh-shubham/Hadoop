-- Slip 12 - Pig Sorting and Filtering
-- Load movie dataset
movies = LOAD 'movies.txt' USING PigStorage(',')
         AS (title:chararray, type:chararray, release_year:int, rating:double);

-- Filter only TV Shows
tv_shows = FILTER movies BY type == 'TV Show';

-- Sort by release year descending
sorted_shows = ORDER tv_shows BY release_year DESC;

-- Get top 10
top_10 = LIMIT sorted_shows 10;

-- Display results
DUMP top_10;

