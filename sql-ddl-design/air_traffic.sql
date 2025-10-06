-- from the terminal run:
-- psql < air_traffic.sql

DROP DATABASE IF EXISTS air_traffic;

CREATE DATABASE air_traffic;

\c air_traffic

CREATE TABLE passengers (
  id SERIAL PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL
);

CREATE TABLE airlines (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE airports (
  id SERIAL PRIMARY KEY, 
  city TEXT NOT NULL,
  country TEXT NOT NULL
);

CREATE TABLE flights (
  id SERIAL PRIMARY KEY,
  departure TIMESTAMP NOT NULL,
  arrival TIMESTAMP NOT NULL,
  airline_id INTEGER REFERENCES airlines(id),
  from_airport_id INTEGER REFERENCES airports(id),
  to_airport_id INTEGER REFERENCES airports(id)
);

CREATE TABLE tickets
(
  id SERIAL PRIMARY KEY,
  seat TEXT NOT NULL,
  passenger_id INTEGER REFERENCES passengers(id),
  flight_id INTEGER REFERENCES flights(id)
);

INSERT INTO passengers (first_name, last_name) VALUES 
  ('Jennifer', 'Finch'),
  ('Thadeus', 'Gathercoal'),
  ('Sonja', 'Pauley'),
  ('Waneta', 'Skeleton'),
  ('Berkie', 'Wycliff'),
  ('Alvin', 'Leathes'),
  ('Cory', 'Squibbes');

INSERT INTO airlines (name) VALUES 
  ('United'),
  ('Delta'),
  ('American Airlines'),
  ('British Airways'),
  ('TUI Fly Belgium'),
  ('Air China'),
  ('Avianca Brasil');

INSERT INTO airports (city, country) VALUES
  ('Washington DC', 'United States'),
  ('Seattle', 'United States'),
  ('Tokyo', 'Japan'),
  ('London', 'United Kingdom'),
  ('Los Angeles', 'United States'),
  ('Las Vegas', 'United States'),
  ('Mexico City', 'Mexico'),
  ('Paris', 'France'),
  ('Casablanca', 'Morocco'),
  ('Dubai', 'UAE'),
  ('Beijing', 'China'),
  ('New York', 'United States'),
  ('Charlotte', 'United States'),
  ('Cedar Rapids', 'United States'),
  ('Chicago', 'United States'),
  ('New Orleans', 'United States'),
  ('Sao Paolo', 'Brazil'),
  ('Santiago', 'Chile');

INSERT INTO flights (departure, arrival, airline_id, from_airport_id, to_airport_id) VALUES
  ('2018-04-08 09:00:00', '2018-04-08 12:00:00', 1, 1, 2),
  ('2018-12-19 12:45:00', '2018-12-19 16:15:00', 4, 3, 4),
  ('2018-01-02 07:00:00', '2018-01-02 08:03:00', 2, 5, 6),
  ('2018-04-15 16:50:00', '2018-04-15 21:00:00', 2, 2, 7),
  ('2018-08-01 18:30:00', '2018-08-01 21:50:00', 5, 8, 9),
  ('2018-10-31 01:15:00', '2018-10-31 12:55:00', 6, 10, 11),
  ('2019-02-06 06:00:00', '2019-02-06 07:47:00', 1, 12, 13),
  ('2018-12-22 14:42:00', '2018-12-22 15:56:00', 3, 14, 15),
  ('2019-02-06 16:28:00', '2019-02-06 19:18:00', 3, 13, 16),
  ('2019-01-20 19:30:00', '2019-01-20 22:45:00', 7, 17, 18);

INSERT INTO tickets (seat, passenger_id, flight_id) VALUES
  ('12A', 1, 1),
  ('14C', 2, 1),
  ('16F', 3, 2),
  ('1A', 4, 3),
  ('7B', 5, 4), 
  ('9D', 6, 5),
  ('11C', 7, 6),
  ('3E', 1, 7),
  ('4F', 2, 8),
  ('8A', 3, 9),
  ('10B', 4, 10);