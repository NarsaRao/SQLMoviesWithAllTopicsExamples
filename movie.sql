-- movies table 2
create table movies(
    movie_id int primary key auto_increment,
    title varchar(255) not null,
    release_year year not null,
    genre varchar(255) not null,
    language varchar(50) default 'Telugu',
    duration int not null,
    rating decimal(3,1),
    director_id int,
    foreign key(director_id) references directors(director_id));
insert into movies values('dabang'
-- example for logical operators
select title,release_year,language from movies where language='Telugu' and release_year<=2022;    
-- directors table1     
create table directors(
     director_id int primary key auto_increment,
     name varchar(50) not null,
     dob date,
     nationality varchar(50),
     awards text);
     
-- actors table3
create table actors(
     actor_id int primary key auto_increment,
     name varchar(50) not null,
     dob date,
     nationality varchar(50),
     debut_year year);
     
-- moviecast tble4
create table movie_cast(
    movie_id int,
    actor_id int,
    role_name varchar(50),
    screentime int,
    foreign key(movie_id) references movies(movie_id),
    foreign key(actor_id) references actors(actor_id),
    primary key(movie_id,actor_id));
    
-- boxoffice table5
create table boxoffice(
    movie_id int,
    budget bigint,
    collectionindia bigint,
    international_collection bigint,
    foreign key(movie_id) references movies(movie_id),
    primary key(movie_id));
SHOW TABLES; 
-- insering director values 
INSERT INTO directors (name, dob, nationality, awards)
VALUES 
('S. S. Rajamouli', '1973-10-10', 'Indian', 'National Award'),
('Sukumar', '1970-01-01', 'Indian', 'Best Director'),
('Christopher Nolan', '1970-07-30', 'British-American', 'Oscar');

-- insering movie values
INSERT INTO movies (title, release_year, genre, duration, rating, director_id)
VALUES 
('RRR', 2022, 'Action', 180, 8.8, 1),
('Pushpa', 2021, 'Action', 170, 8.2, 2),
('Inception', 2010, 'Sci-Fi', 148, 8.8, 3);

-- insering actors values
INSERT INTO actors (name, dob, nationality, debut_year)
VALUES 
('N. T. Rama Rao Jr.', '1983-05-20', 'Indian', 2001),
('Allu Arjun', '1982-04-08', 'Indian', 2003),
('Leonardo DiCaprio', '1974-11-11', 'American', 1991);
-- example for debut_year using comaprison operators
select name,dob from actors where debut_year>=2001;

-- insering movie_cast values
INSERT INTO movie_cast (movie_id, actor_id, role_name, screentime)
VALUES 
(1, 1, 'Bheem', 90),
(1, 2, 'Raju', 85),
(2, 2, 'Pushpa Raj', 100),
(3, 3, 'Cobb', 120);


-- insering boxoffice values
INSERT INTO boxoffice (movie_id, budget, collectionindia, international_collection)
VALUES 
(1, 550000000, 850000000, 700000000),
(2, 200000000, 300000000, 150000000),
(3, 160000000, 500000000, 800000000);
-- example for arithmetic operators
select movie_id,international_collection-budget as profit_loss from boxoffice;
select movie_id,budget*2 as doubled,budget*3 as tripled from boxoffice where budget*3>=600000000;

 
 select * from movies;
 select * from directors;
 select * from actors;
 select * from boxoffice;
 select * from movie_cast;
 -- check constraint example
 create table products(
   pid int primary key,
   price int,
   quantity int check(quantity>=0));
insert into products values(100,1000,-2);  
select * from products; 
 
 

  
    
        
     