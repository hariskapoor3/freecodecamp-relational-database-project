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
-- Name: discovery_info; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.discovery_info (
    discovery_info_id integer NOT NULL,
    name character varying(30) NOT NULL,
    discovery_year integer NOT NULL,
    is_confirmed boolean
);


ALTER TABLE public.discovery_info OWNER TO freecodecamp;

--
-- Name: discovery_info_discovery_info_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.discovery_info_discovery_info_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.discovery_info_discovery_info_id_seq OWNER TO freecodecamp;

--
-- Name: discovery_info_discovery_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.discovery_info_discovery_info_id_seq OWNED BY public.discovery_info.discovery_info_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    galaxy_types_count integer,
    distance_from_earth integer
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
    name character varying(30) NOT NULL,
    is_spherical boolean NOT NULL,
    geological_notes text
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
    name character varying(30) NOT NULL,
    has_life boolean NOT NULL,
    orbital_period_days integer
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
    name character varying(30) NOT NULL,
    surface_temperature numeric,
    is_main_sequence boolean NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_seq OWNER TO freecodecamp;

--
-- Name: star_star_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_seq OWNED BY public.star.star_id;


--
-- Name: discovery_info discovery_info_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery_info ALTER COLUMN discovery_info_id SET DEFAULT nextval('public.discovery_info_discovery_info_id_seq'::regclass);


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

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_seq'::regclass);


--
-- Data for Name: discovery_info; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.discovery_info VALUES (1, 'Yoyager 1', 1977, true);
INSERT INTO public.discovery_info VALUES (2, 'Hubble', 1990, true);
INSERT INTO public.discovery_info VALUES (3, 'James Webb', 2021, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Galaxy has barred spiral shape', 1, 0);
INSERT INTO public.galaxy VALUES (2, 'Triangulum', 'Local group smaller member', 2, 273000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Beautiful spiral structure', 4, 23000000);
INSERT INTO public.galaxy VALUES (6, 'Bode', 'A grand design sipral galaxy', 5, 12000000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Bright nucleus and large bulge', 3, 29000000);
INSERT INTO public.galaxy VALUES (3, 'Andromeda', 'The nearest to Milky Way', 1, 2537000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 3, 'Moon', true, 'Only natural satellite');
INSERT INTO public.moon VALUES (2, 4, 'Diemos', false, 'Small');
INSERT INTO public.moon VALUES (3, 4, 'Phobos', false, 'Lumpy');
INSERT INTO public.moon VALUES (5, 5, 'Io', true, 'Volcanic');
INSERT INTO public.moon VALUES (6, 5, 'Europa', true, 'Icy');
INSERT INTO public.moon VALUES (7, 5, 'Ganymede', true, 'Largest');
INSERT INTO public.moon VALUES (8, 5, 'Callisto', true, 'Cratered');
INSERT INTO public.moon VALUES (9, 6, 'Titan', true, 'Atmophere');
INSERT INTO public.moon VALUES (10, 6, 'Enceladus', true, 'Water');
INSERT INTO public.moon VALUES (11, 6, 'Mimas', true, 'Impact crater');
INSERT INTO public.moon VALUES (12, 6, 'Iapetus', true, 'Two-toned');
INSERT INTO public.moon VALUES (13, 6, 'Rhea', true, 'Icy');
INSERT INTO public.moon VALUES (14, 6, 'Dione', true, 'Water Ice');
INSERT INTO public.moon VALUES (15, 6, 'Tethys', true, 'Canyon');
INSERT INTO public.moon VALUES (16, 5, 'Metis', false, 'Inner');
INSERT INTO public.moon VALUES (17, 5, 'Adrastea', false, 'Ring neighbour');
INSERT INTO public.moon VALUES (18, 5, 'Amalthea', false, 'Red');
INSERT INTO public.moon VALUES (19, 5, 'Thebe', false, 'Faint');
INSERT INTO public.moon VALUES (20, 7, 'Sirus-M1', false, 'Rocky');
INSERT INTO public.moon VALUES (21, 8, 'Sirus-M2', false, 'Cold');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Mercury', false, 88);
INSERT INTO public.planet VALUES (2, 1, 'Venus', false, 225);
INSERT INTO public.planet VALUES (3, 1, 'Earth', true, 365);
INSERT INTO public.planet VALUES (4, 1, 'Mars', false, 687);
INSERT INTO public.planet VALUES (5, 1, 'Jupiter', false, 4333);
INSERT INTO public.planet VALUES (6, 1, 'Saturn', false, 10759);
INSERT INTO public.planet VALUES (7, 2, 'Sirus Prime', false, 1200);
INSERT INTO public.planet VALUES (8, 2, 'Sirius Minor', false, 3500);
INSERT INTO public.planet VALUES (9, 3, 'TRI-Planet A', false, 450);
INSERT INTO public.planet VALUES (10, 3, 'TRI-Planet B', false, 900);
INSERT INTO public.planet VALUES (11, 4, 'Sombrero Prime', false, 600);
INSERT INTO public.planet VALUES (12, 5, 'Whirlpool-1', false, 320);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sun', 5778.5, true);
INSERT INTO public.star VALUES (2, 1, 'Sirius A', 9940.0, true);
INSERT INTO public.star VALUES (3, 2, 'Alpheratz', 13800.2, false);
INSERT INTO public.star VALUES (4, 3, 'Alpha Trianguli', 6350.8, true);
INSERT INTO public.star VALUES (5, 4, 'Sombrero Star Alpha', 12800.0, true);
INSERT INTO public.star VALUES (6, 5, 'Whirlpool Giant', 3500.4, false);


--
-- Name: discovery_info_discovery_info_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.discovery_info_discovery_info_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_seq', 6, true);


--
-- Name: discovery_info discovery_info_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery_info
    ADD CONSTRAINT discovery_info_name_key UNIQUE (name);


--
-- Name: discovery_info discovery_info_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery_info
    ADD CONSTRAINT discovery_info_pkey PRIMARY KEY (discovery_info_id);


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

