CREATE TABLE IF NOT EXISTS жанр
(
	жанр_id SERIAL PRIMARY KEY,
	имя_жанра VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS исполнитель
(
	исполнитель_id SERIAL PRIMARY KEY,
	имя_исполнителя VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS жанр_исполнитель
(
	жанр_id INTEGER REFERENCES жанр(жанр_id),
	исполнитель_id INTEGER REFERENCES исполнитель(исполнитель_id),

	CONSTRAINT жанр_исполнитель_pkey PRIMARY KEY (жанр_id, исполнитель_id)
);

CREATE TABLE IF NOT EXISTS альбом
(
	альбом_id SERIAL PRIMARY KEY,
	название_альбома VARCHAR(100) NOT NULL,
	год_выпуска INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS исполнитель_альбом
(
	исполнитель_id INTEGER REFERENCES исполнитель(исполнитель_id),
	альбом_id INTEGER REFERENCES альбом(альбом_id),

	CONSTRAINT исполнитель_альбом_pkey PRIMARY KEY (исполнитель_id, альбом_id)
);

CREATE TABLE IF NOT EXISTS трек
(
	трек_id SERIAL PRIMARY KEY,
	название_трека VARCHAR(100) NOT NULL,
	длительность_трека INTEGER NOT NULL,
	альбом_id INTEGER REFERENCES альбом(альбом_id)
);

CREATE TABLE IF NOT EXISTS сборник
(
	сборник_id SERIAL PRIMARY KEY,
	год_выпуска INTEGER NOT NULL,
	название VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS трек_сборник
(
	трек_id INTEGER REFERENCES трек(трек_id),
	сборник_id INTEGER REFERENCES сборник(сборник_id),

	CONSTRAINT трек_сборник_pkey PRIMARY KEY (трек_id, сборник_id) 
);