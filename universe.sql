--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(50) NOT NULL,
    size integer NOT NULL,
    is_hazardous boolean NOT NULL
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.asteroid ALTER COLUMN asteroid_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.asteroid_asteroid_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_type character varying(30) NOT NULL,
    distance_from_earth integer NOT NULL,
    has_life boolean NOT NULL,
    description text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.galaxy ALTER COLUMN galaxy_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.galaxy_galaxy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    planet_id integer NOT NULL,
    is_spherical boolean NOT NULL,
    distance_from_planet integer NOT NULL,
    description text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.moon ALTER COLUMN moon_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.moon_moon_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_id integer NOT NULL,
    has_life boolean NOT NULL,
    radius integer NOT NULL,
    planet_type character varying(30),
    description text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.planet ALTER COLUMN planet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.planet_planet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    is_spherical boolean NOT NULL,
    temperature numeric
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.star ALTER COLUMN star_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.star_star_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid OVERRIDING SYSTEM VALUE VALUES (1, 'asteroid_1', 1, false);
INSERT INTO public.asteroid OVERRIDING SYSTEM VALUE VALUES (2, 'asteroid_2', 2, false);
INSERT INTO public.asteroid OVERRIDING SYSTEM VALUE VALUES (3, 'asteroid_3', 3, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (1, 'galaxy_1', 'type', 1, false, 'desc');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (2, 'galaxy_2', 'type', 2, false, 'desc');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (3, 'galaxy_3', 'type', 3, false, 'desc');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (4, 'galaxy_4', 'type', 4, false, 'desc');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (5, 'galaxy_5', 'type', 5, false, 'desc');
INSERT INTO public.galaxy OVERRIDING SYSTEM VALUE VALUES (6, 'galaxy_6', 'type', 6, false, 'desc');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (1, 'moon_1', 1, true, 1, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (2, 'moon_2', 1, true, 2, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (3, 'moon_3', 2, true, 3, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (4, 'moon_4', 2, true, 4, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (5, 'moon_5', 3, true, 5, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (6, 'moon_6', 3, true, 6, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (7, 'moon_7', 4, true, 7, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (8, 'moon_8', 4, true, 8, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (9, 'moon_9', 5, true, 9, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (10, 'moon_10', 5, true, 10, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (11, 'moon_11', 6, true, 11, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (12, 'moon_12', 6, true, 12, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (13, 'moon_13', 7, true, 13, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (14, 'moon_14', 7, true, 14, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (15, 'moon_15', 8, true, 15, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (16, 'moon_16', 8, true, 16, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (17, 'moon_17', 9, true, 17, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (18, 'moon_18', 9, true, 18, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (19, 'moon_19', 10, true, 19, 'd');
INSERT INTO public.moon OVERRIDING SYSTEM VALUE VALUES (20, 'moon_20', 10, true, 20, 'd');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (1, 'planet_1', 1, false, 1, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (2, 'planet_2', 1, false, 2, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (3, 'planet_3', 2, false, 3, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (4, 'planet_4', 2, false, 4, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (5, 'planet_5', 3, false, 5, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (6, 'planet_6', 3, false, 6, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (7, 'planet_7', 4, false, 7, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (8, 'planet_8', 4, false, 8, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (9, 'planet_9', 5, false, 9, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (10, 'planet_10', 5, false, 10, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (11, 'planet_11', 6, false, 11, 'type', 'desc');
INSERT INTO public.planet OVERRIDING SYSTEM VALUE VALUES (12, 'planet_12', 6, false, 12, 'type', 'desc');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (1, 'star_1', 1, 1, true, 1);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (2, 'star_2', 1, 2, true, 2);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (3, 'star_3', 2, 3, true, 3);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (4, 'star_4', 2, 4, true, 4);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (5, 'star_5', 3, 5, true, 5);
INSERT INTO public.star OVERRIDING SYSTEM VALUE VALUES (6, 'star_6', 3, 6, true, 6);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--
