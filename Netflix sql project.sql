Create database netflix_db;
use netflix_db;

/* Table Creation */ 

create table netflix_titles (
	  show_id varchar(10),
      type varchar(20),
      title varchar(255),
      director varchar(255),
      cast text,
      country varchar(20),
      date_added varchar(50),
      release_year int,
      rating varchar(50),
      listed_in varchar(255),
      description text );
    
      /* Preview Data */
      
    select * from netflix_titles;
            select * from netflix_titles limit 10;

/* KPI Queries */

	select 
           (select count(*)
			    from netflix_titles
				where type = 'movie') as total_movies, 
                
			(select count(*)
			    from netflix_titles
				where type = 'tv show') as total_tv_shows,
                
			(select director
					from netflix_titles
                    where director is not null and director <> ''
                    group by director
                    order by count(*) desc
                    limit 1) as most_frequent_director,
                    
             (select listed_in
				     from netflix_titles
					 group by listed_in
					 order by count(*) desc
                     limit 1) as top_genre,      
                 
                 (select max(release_year )
                         from netflix_titles ) as
                         latest_release_year;
                         
 /* Titles By Release Year */
 
			select release_year,
					 count(*) as total_titles
					 from netflix_titles
                     where release_year is not null
					 group by release_year
					 order by release_year;
                     
/* Movies vs Shows */                     
                         
                select type,
                       count(*) as total_titles
                       from netflix_titles
                       group by type;
                
/* Top % Countries */                
                
                select country, 
					   count(*) as total_titles
					   from netflix_titles
					   where country is not null and country <> ''
					   group by country
					   order by total_titles desc limit 5;
                                
/* Titles By Ratings */            

			select rating, 
					   count(*) as total_titles
					   from netflix_titles
					   where rating is not null 
					   group by rating
					   order by total_titles desc;
                    
 /* Top Gener */ 
 
		select listed_in as genre,
               count(*) as total_titles
			   from netflix_titles
			   group by listed_in
			   order by total_titles desc limit 10;
 
 /* Gener Trend By Year */
                      
          	select release_year,
				   listed_in as genre,
				   count(*) as total_titles
				   from netflix_titles
				   where release_year is not null
				   group by release_year, genre
				   order by release_year,  total_titles desc;    
                   
/* Country vs Year Distribution */                   
                      
                  select country, 
                         release_year,
						 count(*) as total_titles
						 from netflix_titles
						 where country is not null and country <> ''
						 group by country, release_year
						 order by country, release_year;
                                
				