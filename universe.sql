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
    name character varying(100) NOT NULL,
    diameter_km integer NOT NULL,
    is_hazardous boolean DEFAULT false NOT NULL,
    discovery_year integer
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteriod_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteriod_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteriod_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteriod_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteriod_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    star_count integer NOT NULL,
    mass numeric(10,2),
    has_life boolean DEFAULT false NOT NULL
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
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    diameter_km integer NOT NULL,
    orbital_period_days numeric(8,2),
    has_atmosphere boolean DEFAULT false NOT NULL,
    discovered_year integer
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
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_type character varying(50) NOT NULL,
    diameter_km integer NOT NULL,
    distance_from_star numeric(8,3),
    has_water boolean DEFAULT false NOT NULL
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
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_type character varying(50) NOT NULL,
    age_millions_years integer NOT NULL,
    mass numeric(8,2),
    description text,
    is_visible boolean DEFAULT true NOT NULL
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteriod_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 939, false, 1801);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 525, false, 1807);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 512, false, 1802);
INSERT INTO public.asteroid VALUES (4, 'Hygiea', 434, false, 1849);
INSERT INTO public.asteroid VALUES (5, 'Eros', 17, true, 1898);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'spiral', 400000000, 1.50, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'spiral', 1000000000, 1.50, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulam', 'spiral', 400000000, 1.50, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'spiral', 100000000, 1.55, true);
INSERT INTO public.galaxy VALUES (5, 'Sombero', 'elliptical', 80000000, 0.80, false);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'irregular', 30000000, 0.01, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 'Betelgeuse I-d', 1000, 15.60, false, 2011);
INSERT INTO public.moon VALUES (2, 1, 'Betelgeuse I-c', 1500, 9.20, true, 2011);
INSERT INTO public.moon VALUES (3, 1, 'Betelgeuse I-b', 1800, 5.70, false, 2010);
INSERT INTO public.moon VALUES (4, 1, 'Betelgeuse I-a', 2000, 3.10, false, 2010);
INSERT INTO public.moon VALUES (5, 2, 'Sirius II-b', 800, 14.30, true, 2005);
INSERT INTO public.moon VALUES (6, 2, 'Sirius II-a', 1200, 6.80, false, 2005);
INSERT INTO public.moon VALUES (7, 3, 'Sirius I-d', 250, 18.40, false, 2003);
INSERT INTO public.moon VALUES (8, 3, 'Sirius I-c', 400, 12.10, true, 2002);
INSERT INTO public.moon VALUES (9, 3, 'Sirius I-b', 900, 7.20, false, 2001);
INSERT INTO public.moon VALUES (10, 3, 'Sirius I-a', 1500, 4.50, false, 2001);
INSERT INTO public.moon VALUES (11, 4, 'Deimos', 12, 1.26, false, 1877);
INSERT INTO public.moon VALUES (12, 4, 'Phobos', 22, 0.32, false, 1877);
INSERT INTO public.moon VALUES (13, 5, 'Moon', 3475, 27.32, true, 1610);
INSERT INTO public.moon VALUES (14, 8, 'Alpheratz I-a', 700, 2.40, false, 2012);
INSERT INTO public.moon VALUES (15, 9, 'M51-ULS-1 I-b', 1050, 7.50, false, 2015);
INSERT INTO public.moon VALUES (16, 9, 'M51-ULS-1 I-a', 1300, 3.80, false, 2015);
INSERT INTO public.moon VALUES (17, 10, 'Sanduleak I-a', 850, 3.50, false, 2018);
INSERT INTO public.moon VALUES (18, 3, 'Sirius I-e', 200, 24.10, false, 2023);
INSERT INTO public.moon VALUES (19, 4, 'Mars III', 300, 5.20, false, 2023);
INSERT INTO public.moon VALUES (20, 5, 'Earth II', 400, 10.50, false, 2023);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Betelgeuse I', 'gas giant', 160000, 2.100, false);
INSERT INTO public.planet VALUES (2, 2, 'Sirius II', 'ice giant', 50000, 8.500, true);
INSERT INTO public.planet VALUES (3, 2, 'Sirius I', 'gas giant', 140000, 3.200, false);
INSERT INTO public.planet VALUES (4, 3, 'Mars', 'rocky', 6779, 1.520, true);
INSERT INTO public.planet VALUES (5, 3, 'Earth', 'rocky', 12742, 1.000, true);
INSERT INTO public.planet VALUES (6, 3, 'Venus', 'rocky', 12104, 0.720, false);
INSERT INTO public.planet VALUES (7, 3, 'Mercury', 'rocky', 4879, 0.390, false);
INSERT INTO public.planet VALUES (8, 4, 'Alpheratz I', 'rocky', 9000, 0.850, false);
INSERT INTO public.planet VALUES (9, 5, 'M51-ULS-1 I', 'gas giant', 150000, 1.100, false);
INSERT INTO public.planet VALUES (10, 6, 'Sanduleak I', 'rocky', 8000, 0.600, false);
INSERT INTO public.planet VALUES (11, 2, 'Sirius III', 'rocky', 9000, 0.600, false);
INSERT INTO public.planet VALUES (12, 3, 'Sun b', 'gas giant', 50000, 5.200, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Betelgeuse', 'red supergiant', 10, 16.50, 'A large red supergiant in the constellation Orion.', true);
INSERT INTO public.star VALUES (2, 1, 'Sirius', 'A-type', 240, 2.06, 'The brightest star in the night sky.', true);
INSERT INTO public.star VALUES (3, 1, 'Sun', 'G-type', 4600, 1.00, 'The star at the center of our solar system.', true);
INSERT INTO public.star VALUES (4, 2, 'Alpheratz', 'B-type', 60, 3.60, 'A bright star in the constellation Andromeda.', true);
INSERT INTO public.star VALUES (5, 4, 'M51-ULS-1', 'X-ray binary', 1000, 20.00, 'A binary star system in the Whirlpool galaxy.', true);
INSERT INTO public.star VALUES (6, 6, 'Sanduleak -69 202', 'blue supergiant', 11, 20.00, 'The star that exploded as Supernova 1987A.', false);


--
-- Name: asteriod_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteriod_asteroid_id_seq', 5, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 12, true);


--
-- Name: asteroid asteriod_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteriod_name_key UNIQUE (name);


--
-- Name: asteroid asteriod_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteriod_pkey PRIMARY KEY (asteroid_id);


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

