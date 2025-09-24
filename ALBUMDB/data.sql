INSERT INTO artist 
 (fName, lName)
 VALUES
 ('Adam', 'Young'),
 ('Aretha', 'Franklin'),
 ('Billie','Holiday'),
 ('Carlos', 'Santana'),
 ('Carole','King'),
 ('Common','Null'),
 ('Ed','Sheeran'),
 ('Elvis',' Presley'),
 ('Eryka','Buda'),
 ('John','Coltrane'),
 ('Johnny','Cash'),
 ('Karen','Carpenter'),
 ('Marvin','Gaye'),
 ('MeatLoaf','NULL'),
 ('Micheal','Jackson'),
 ('Miles','Davis'),
 ('Patsy',' Cline'),
 ('Prince','NULL'),
 ('Stevie','Wonder');
       

 INSERT INTO band (band) 
 VALUES
('Beatles, The'),
('Black Sabath'),
('Blue Moon Boys'),
('Carpenters, The'),
('Common Kings'),
('Count Basie Orchestra'),
('Counting Crows'),
('Depeche Mode'),
('Dire Straights'),
('Doors, The'),
('Eagles, The'),
('Earth Wind and Fire'),
('Fleetwood Mac'),
('Genesis'),
('Jackson 5'),
('John Coltrane Quartet'),
('Jordanaires'),
('Led Zeppelin'),
('Mana'),
('Men at Work'),
('Miles Davis Quintet'),
('Moonglows'),
('Neverland Express, The '),
('Nightwish'),
('Nirvana'),
('Owl City'),
('Queen'),
('RadioHead'),
('RC and the Gritz'),
('Revolution'),
('Rolling Stones'),
('Roots'),
('Rush'),
('Section, The'),
('Tennesee Three, The'),
('U2'),
('Who, The'),
('Wonderlove');

INSERT INTO lable (lable) 
 VALUES
('A&M'),
('ABC Music'),
('Anthem Records'),
('Arista Records'),
('Asylum Records'),
('Atlantic Records'),
('BGO Records'),
('Capitol and Parlophone Records'),
('Capitol Records'),
('Clef/Verbe Records'),
('Cleveland International'),
('Columbia Records'),
('Columbia/Legacy'),
('Decca Records'),
('DGC Records'),
('Elecktra'),
('Epic Records'),
('Geffen Records'),
('Gingerbreadman Records'),
('Hollywood Records'),
('Impulse Records'),
('MCA Records'),
('Mercury Records'),
('Motown'),
('Ode Records'),
('RCA Victor'),
('Sire Records'),
('Spine Farm'),
('Swan Song Records'),
('Tamala Records'),
('Track Records'),
('Universal Republic Records'),
('Vertigo'),
('Vigin Records'),
('Violator Records'),
('Warner Bros');

INSERT INTO album (title, artist_id, band_id, lable_id, yr_released)
VALUES
('A Love Supreme', 10, 16, 21, 1964);

INSERT INTO album (title, artist_id, band_id, lable_id, yr_released)
VALUES
('ABC', NULL, 15,24 ,1970) ;


INSERT INTO album (title, artist_id, band_id, lable_id, yr_released)
VALUES
('All n All', NULL, 12, 12, 1977);

INSERT INTO album (title, artist_id, band_id, lable_id, yr_released)
VALUES
('Big Fun', 16, 21, 12, 1974),
('I Never Loved a Man the Way I Loved You',2 , NULL , 6, 1967),
('Phillidephia Halflife', NULL, 32, 18, 1996),
('Led Zeplin', NULL, 18, 29, 1971),
('Like Water for Chocolate', 6, 5, 22, 2000);

INSERT INTO album (title, artist_id, band_id, lable_id, yr_released)
VALUES
("Mama's Gun", 9, 29, 24, 2000),
('Paranoid', NULL, 2, 33, 1970),
('Tapestry', 5, 34, 25, 1971),
('The Doors', NULL, 10, 16, 1967),
('Play', 7, NULL, 19, 2025),
('Supernatural', 4, 19, 4, 1999),
('Lady Sings the Blues', 3, 6, 10, 1956);

INSERT INTO album (title, artist_id, band_id, lable_id, yr_released)
VALUES
('Purple Rain', 18, 30, 36, 1984),
('Violator', NULL, 8, 27, 1990),
('Rumours', NULL, 13, 36, 1977),
('The Beatles Greatest Hits 2023', NULL, 1, 9, 2023),
('The Carpenters', 13, 4, 1, 1971),
('Queen Greatest Hits', NULL, 27, 20, 1992),
('Nevermind', NULL, 25, 15, 1991),
('Grace under Pressure', NULL, 33, 23, 1984),
('Moving Pictures', NULL, 33, 3, 1978),
('Bat Out of Hell', 14, 23, 17, 1977);





INSERT INTO album (title, artist_id, band_id, lable_id, yr_released)
VALUES
('Songs in the Key of Life', 19, 39, 30, 1976);



('Doors Greatest Hits', NULL, 10, 16, 1980),
('Eagles Greatest Hits', NULL, 11, 5, 1982),
('Next', NULL, 38, 30, 1971);



('The Essential Johnny Cash', 11, 36, 13, 2002);


('Aftermath', NULL, 31, 14, 1996),
('Aftermath', NULL, 9, 33, 1989),
("What's Going On?", 13, 22, 30, 1971),
('The Essential Men at Work', NULL, 20, 13, 2003),
('U2 18 Singles Album', Null, 37, 23, 2006),
('A Tribute to Patsy Cline', 17, 17, 14, 1963),
('August and Everything After', NULL, 7, 18, 1993),
('The Bends', NULL, 28, 17, 1995),
('Off the Wall', 15, NULL, 17, 1979),
("Elvis's Golden Records", 8, 3, 26, 1958),
('Platinum Collection Genesis', NULL, 14, 34, 2004),
('Ocean Eyes', 1, 26, 32, 2009),
('Once', NULL, 24, 28, 2004);

SELECT album.title, artist.lName, artist.fName, album.yr_released 
FROM album
JOIN artist
ON album.artist_id = artist.artist_id;

//shortcut samething
SELECT al.title, ar.lName, ar.fName,al.yr_released
FROM album al
JOIN artist ar
USING (artist_id);

Select al.title,ar.lName, ar.fName, al.yr_released
FROM album al
LEFT OUTER JOIN artist ar ON al.artist_id = ar.artist_id
LEFT OUTER JOIN band b ON al.band_id;

SELECT al.title,
CASE 
    WHEN ar.fName IS NULL THEN
    ELSE ar.fName
    END fName
CASE 
    WHEN ar.lName IS NULL THEN
    ELSE b.band
    END lName
CASE 
    WHEN b.band IS NULL THEN
    ELSE b.band
    END band,
al.yr_released
FROM album al
LEFT OUTER JOIN artist ar ON al.artist_id = ar.artist_id
LEFT OUTER JOIN band b ON al.band_id = b.band_id;
