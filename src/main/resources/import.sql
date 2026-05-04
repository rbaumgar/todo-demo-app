DROP TABLE IF EXISTS todo;

CREATE TABLE todo (id SERIAL PRIMARY KEY, title TEXT NOT NULL, completed BOOLEAN, ordering INTEGER, url TEXT);

INSERT INTO todo(title, completed, ordering, url) VALUES ('Introduction to Quarkus', true, 0, null);
INSERT INTO todo(title, completed, ordering, url) VALUES ('Hibernate with Panache', false, 1, null);
INSERT INTO todo(title, completed, ordering, url) VALUES ('Visit Quarkus web site', false, 2, 'https://quarkus.io');
INSERT INTO todo(title, completed, ordering, url) VALUES ('Star Quarkus project', false, 3, 'https://github.com/quarkusio/quarkus/');

ALTER SEQUENCE todo_seq RESTART WITH 5;
