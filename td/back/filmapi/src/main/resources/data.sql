-- 1. Ajout de 500 acteurs (IDs 11 à 510)
INSERT INTO acteur (id, nom, prenom)
SELECT
    10 + i AS id,
    (ARRAY['DiCaprio', 'Gordon-Levitt', 'Neill', 'Dern', 'Stone', 'Gosling', 'Lawrence', 'Hutcherson', 'Nolan', 'Spielberg', 'Chazelle', 'Ross', 'Portman', ' Bale', 'Cruise', ' Blanchett', 'McAvoy', 'Fassbender', 'Adams', 'Pattinson'])[1 + (i % 20)] || '_' || i AS nom,
    (ARRAY['Leonardo', 'Joseph', 'Sam', 'Laura', 'Emma', 'Ryan', 'Jennifer', 'Josh', 'Christopher', 'Steven', 'Damien', 'Gary', 'Natalie', 'Christian', 'Tom', 'Cate', 'James', 'Michael', 'Amy', 'Robert'])[1 + (i % 20)] AS prenom
FROM generate_series(1, 500) AS s(i);

-- 2. Ajout de 5 000 films (IDs 6 à 5005)
INSERT INTO film (id, titre, realisateur, date_sortie, genre)
SELECT
    5 + i AS id,
    (ARRAY['Inception', 'Jurassic Park', 'Lalaland', 'Hunger Games', 'Interstellar', 'Dunkerque', 'Matrix', 'Avatar', 'Gladiator', 'Blade Runner', 'Arrival', 'Memento'])[1 + (i % 12)] || ' #' || i AS titre,
    (ARRAY['Christopher Nolan', 'Steven Spielberg', 'Damien Chazelle', 'Gary Ross', 'Denis Villeneuve', 'Ridley Scott', 'James Cameron', 'Quentin Tarantino'])[1 + (i % 8)] AS realisateur,
    DATE '1975-01-01' + ((i * 37) % 18000) AS date_sortie,
    (ARRAY['SCIENCE_FICTION', 'ACTION', 'ROMANCE', 'DRAME', 'THRILLER', 'COMEDIE'])[1 + (i % 6)] AS genre
FROM generate_series(1, 5000) AS s(i);

-- 3. Association de 2 acteurs par film (10 000 lignes dans film_acteurs)
INSERT INTO film_acteurs (id_film, id_acteur)
SELECT
    5 + i AS id_film,
    11 + ((i * 2) % 500) AS id_acteur
FROM generate_series(1, 5000) AS s(i)
UNION ALL
SELECT
    5 + i AS id_film,
    11 + (((i * 2) + 1) % 500) AS id_acteur
FROM generate_series(1, 5000) AS s(i);