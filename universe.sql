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
-- Name: description; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.description (
    body_description text,
    name character varying(20) NOT NULL,
    galaxy_id integer NOT NULL,
    planet_id integer,
    description_id integer NOT NULL
);


ALTER TABLE public.description OWNER TO freecodecamp;

--
-- Name: description_description_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.description_description_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.description_description_id_seq OWNER TO freecodecamp;

--
-- Name: description_description_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.description_description_id_seq OWNED BY public.description.description_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    galaxy_type character varying(20),
    age_in_million_years numeric(10,1),
    number_of_stars integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    is_spherical boolean DEFAULT true NOT NULL,
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    distance_from_planet integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    star_id integer,
    is_spherical boolean DEFAULT false NOT NULL,
    has_life boolean DEFAULT false NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20) NOT NULL,
    galaxy_id integer,
    age_in_million_years integer,
    number_of_planets integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: description description_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.description ALTER COLUMN description_id SET DEFAULT nextval('public.description_description_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: description; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.description VALUES ('The Milky Way is a barred spiral galaxy containing our solar system. It spans over 100,000 light-years and hosts billions of stars.', 'Milky Overview', 1, NULL, 1);
INSERT INTO public.description VALUES ('Andromeda is the closest spiral galaxy to the Milky Way and is on a collision course with it in about 4.5 billion years.', 'Andromeda Profile', 2, NULL, 2);
INSERT INTO public.description VALUES ('The Cartwheel Galaxy is a rare ring galaxy formed by a high-speed collision, triggering intense star formation in its outer ring.', 'Cartwheel Snapshot', 6, NULL, 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0.0, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2537000.0, NULL);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 3000000.0, NULL);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Elliptical', 29000000.0, NULL);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 23000000.0, NULL);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Ring', 400000.0, 10000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (9, true, 6, 'Luna', 384400);
INSERT INTO public.moon VALUES (10, true, 7, 'Phobos', 9376);
INSERT INTO public.moon VALUES (11, true, 8, 'Kepler Moon', 42000);
INSERT INTO public.moon VALUES (12, true, 9, 'Gliese Moon', 60000);
INSERT INTO public.moon VALUES (13, true, 10, 'HD Moon', 70000);
INSERT INTO public.moon VALUES (14, true, 11, 'Tau Moon', 45000);
INSERT INTO public.moon VALUES (15, true, 12, 'Altair Minor', 38000);
INSERT INTO public.moon VALUES (16, true, 13, 'Almach Moon', 52000);
INSERT INTO public.moon VALUES (17, true, 14, 'M33 Companion', 61000);
INSERT INTO public.moon VALUES (18, true, 15, 'Sombrero Rock', 75000);
INSERT INTO public.moon VALUES (19, true, 16, 'Cartwheel Dust', 90000);
INSERT INTO public.moon VALUES (20, true, 17, 'Vega Echo', 47000);
INSERT INTO public.moon VALUES (21, true, 18, 'Rigel Shard', 68000);
INSERT INTO public.moon VALUES (22, true, 19, 'Proxima Echo', 42000);
INSERT INTO public.moon VALUES (23, true, 20, 'Sirius Halo', 55000);
INSERT INTO public.moon VALUES (24, true, 6, 'Lunara', 385000);
INSERT INTO public.moon VALUES (25, true, 7, 'Aether', 42000);
INSERT INTO public.moon VALUES (26, true, 8, 'Nyx', 61000);
INSERT INTO public.moon VALUES (27, true, 9, 'Thalos', 72000);
INSERT INTO public.moon VALUES (28, true, 10, 'Zephra', 54000);
INSERT INTO public.moon VALUES (29, true, 11, 'Cinder', 47000);
INSERT INTO public.moon VALUES (30, true, 12, 'Echo', 51000);
INSERT INTO public.moon VALUES (31, true, 13, 'Solace', 66000);
INSERT INTO public.moon VALUES (32, true, 14, 'Drift', 58000);
INSERT INTO public.moon VALUES (33, true, 15, 'Umbra', 69000);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (6, 1, true, true, 'Earth');
INSERT INTO public.planet VALUES (7, 1, true, false, 'Mars');
INSERT INTO public.planet VALUES (8, 3, true, false, 'Kepler-22b');
INSERT INTO public.planet VALUES (9, 5, true, false, 'Gliese 581g');
INSERT INTO public.planet VALUES (10, 4, true, false, 'HD 209458 b');
INSERT INTO public.planet VALUES (11, 2, true, false, 'Tau Ceti f');
INSERT INTO public.planet VALUES (12, 6, true, false, 'Altair b');
INSERT INTO public.planet VALUES (13, 7, true, true, 'Almach Prime');
INSERT INTO public.planet VALUES (14, 8, true, false, 'M33-X1');
INSERT INTO public.planet VALUES (15, 9, true, false, 'Sombrero b');
INSERT INTO public.planet VALUES (16, 10, true, false, 'Cartwheel-1');
INSERT INTO public.planet VALUES (17, 3, true, false, 'Vega Minor');
INSERT INTO public.planet VALUES (18, 4, true, false, 'Rigel Beta');
INSERT INTO public.planet VALUES (19, 5, true, true, 'Proxima b');
INSERT INTO public.planet VALUES (20, 1, true, false, 'Sirius C');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sirius', 1, 230, 2);
INSERT INTO public.star VALUES (2, 'Betelgeuse', 2, 8000, 0);
INSERT INTO public.star VALUES (3, 'Vega', 1, 455, 1);
INSERT INTO public.star VALUES (4, 'Rigel', 3, 9000, 3);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 1, 4500, 1);
INSERT INTO public.star VALUES (6, 'Altair', 1, 1200, 3);
INSERT INTO public.star VALUES (7, 'Almach', 2, 5000, 2);
INSERT INTO public.star VALUES (8, 'M33-V1', 3, 8000, 1);
INSERT INTO public.star VALUES (9, 'Sombrero Prime', 4, 9500, 4);
INSERT INTO public.star VALUES (10, 'CW-Alpha', 6, 300, 2);


--
-- Name: description_description_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.description_description_id_seq', 33, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 5, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 33, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 10, true);


--
-- Name: description description_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.description
    ADD CONSTRAINT description_name_key UNIQUE (name);


--
-- Name: description description_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.description
    ADD CONSTRAINT description_pkey PRIMARY KEY (description_id);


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

