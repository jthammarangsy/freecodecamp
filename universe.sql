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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(12),
    description text,
    galaxy_type text,
    age_in_millions_of_years integer NOT NULL,
    is_spiral boolean,
    distance_from_earth numeric NOT NULL,
    discovery_year integer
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
-- Name: mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mission (
    name character varying(12),
    description text,
    launch_year integer NOT NULL,
    duration_days numeric NOT NULL,
    crew_count integer,
    successful boolean,
    mission_id integer NOT NULL
);


ALTER TABLE public.mission OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.mission_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mission_mission_id_seq OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.mission_mission_id_seq OWNED BY public.mission.mission_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    planet_id integer,
    name character varying(12),
    description text,
    diameter integer NOT NULL,
    distance_from_planet numeric NOT NULL,
    temperature integer,
    atmosphere boolean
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
    name character varying(12),
    description text,
    age_in_millions_of_years integer NOT NULL,
    population integer NOT NULL,
    gravity boolean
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
    galaxy_id integer,
    name character varying(12),
    description text,
    age_in_millions_of_years integer NOT NULL,
    temperature numeric,
    mass integer NOT NULL,
    is_binary boolean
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: mission mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission ALTER COLUMN mission_id SET DEFAULT nextval('public.mission_mission_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'MilkyWay', 'Our home galaxy with a barred spiral structure and mulitple arms.', 'Barred Spiral', 13600, true, 0, 1610);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy to the milky way and part of the local group.', 'Spiral', 10000, true, 2537000, 1764);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'A smaller spiral galaxy in the local group', 'Spiral', 12000, true, 300000, 1850);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Bright central bulge with a promien t dust lane that resembles a hat', 'Lenticular', 13000, false, 2900000, 1781);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'A classical interacting galaxy with well defined arms', 'Spiral', 11500, true, 2300000, 1845);
INSERT INTO public.galaxy VALUES (6, 'Mangellanic', 'An irregular satellite galaxy near the milky way', 'Irregular', 11000, false, 163000, 1519);


--
-- Data for Name: mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mission VALUES ('ApolloX', 'Moon landing test', 1969, 8, 3, true, 1);
INSERT INTO public.mission VALUES ('VoyagerX', 'Outer system fly', 1977, 4380, 0, true, 2);
INSERT INTO public.mission VALUES ('OrionDemo', 'Crew capsule demo', 2022, 25, 4, false, 3);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 'LunaA', 'Rocky moon', 3475, 384400, -20, false);
INSERT INTO public.moon VALUES (2, 1, 'LunaB', 'Cratered moon', 1200, 210000, -80, false);
INSERT INTO public.moon VALUES (3, 2, 'VeneraA', 'Cloudy moon', 1500, 300000, 120, true);
INSERT INTO public.moon VALUES (4, 2, 'VeneraB', 'Hot small moon', 800, 190000, 200, false);
INSERT INTO public.moon VALUES (5, 3, 'TerraA', 'Blue ice moon', 1800, 410000, -60, true);
INSERT INTO public.moon VALUES (6, 3, 'TerraB', 'Dusty moon', 900, 260000, -10, false);
INSERT INTO public.moon VALUES (7, 4, 'AresA', 'Tiny moon', 22, 9400, -40, false);
INSERT INTO public.moon VALUES (8, 4, 'AresB', 'Dark moon', 12, 23460, -70, false);
INSERT INTO public.moon VALUES (9, 5, 'SiriusM1', 'Icy moon', 1100, 520000, -140, true);
INSERT INTO public.moon VALUES (10, 5, 'SiriusM2', 'Rocky moon', 700, 350000, -90, false);
INSERT INTO public.moon VALUES (11, 6, 'SiriusM3', 'Cracked ice', 980, 410000, -160, true);
INSERT INTO public.moon VALUES (12, 6, 'SiriusM4', 'Grey moon', 640, 280000, -110, false);
INSERT INTO public.moon VALUES (13, 7, 'BetelM1', 'Stormy moon', 3000, 900000, -30, true);
INSERT INTO public.moon VALUES (14, 7, 'BetelM2', 'Ring shepherd', 500, 450000, -100, false);
INSERT INTO public.moon VALUES (15, 8, 'BetelM3', 'Bright moon', 2200, 800000, -55, true);
INSERT INTO public.moon VALUES (16, 8, 'BetelM4', 'Crater field', 450, 420000, -130, false);
INSERT INTO public.moon VALUES (17, 9, 'ProxM1', 'Cold moon', 1000, 330000, -170, true);
INSERT INTO public.moon VALUES (18, 9, 'ProxM2', 'Frozen rock', 600, 210000, -190, false);
INSERT INTO public.moon VALUES (19, 10, 'ProxM3', 'Outer moon', 300, 600000, -210, false);
INSERT INTO public.moon VALUES (20, 10, 'ProxM4', 'Icy pebble', 180, 710000, -230, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'MercuryX', 'Small rocky world', 4500, 0, true);
INSERT INTO public.planet VALUES (2, 1, 'VenusX', 'Thick cloudy air', 4600, 0, true);
INSERT INTO public.planet VALUES (3, 2, 'SiriusP1', 'Hot rocky planet', 300, 0, false);
INSERT INTO public.planet VALUES (4, 2, 'SiriusP2', 'Icy outer planet', 350, 0, false);
INSERT INTO public.planet VALUES (5, 3, 'BetelP1', 'Gas giant world', 20, 0, false);
INSERT INTO public.planet VALUES (6, 3, 'BetelP2', 'Ringed giant', 25, 0, false);
INSERT INTO public.planet VALUES (7, 4, 'ProxP1', 'Tidal locked', 5000, 0, true);
INSERT INTO public.planet VALUES (8, 4, 'ProxP2', 'Distant cold', 5100, 0, true);
INSERT INTO public.planet VALUES (9, 5, 'RigelP1', 'Ice giant', 15, 0, false);
INSERT INTO public.planet VALUES (10, 5, 'RigelP2', 'Frozen windy', 18, 0, true);
INSERT INTO public.planet VALUES (11, 6, 'VegaP1', 'Rocky super', 600, 0, true);
INSERT INTO public.planet VALUES (12, 6, 'VegaP2', 'Dry highlands', 650, 0, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sol', 'Yellow main sequence star', 4600, 5778, 1, false);
INSERT INTO public.star VALUES (2, 2, 'Sirius', 'Bright nearby store', 242, 9949, 2, true);
INSERT INTO public.star VALUES (3, 3, 'Betelgeuse', 'Red supergiant star', 10, 3500, 20, false);
INSERT INTO public.star VALUES (4, 4, 'Proxima', 'Small red dwarf star', 4800, 3042, 1, true);
INSERT INTO public.star VALUES (5, 5, 'Rigel', 'Blue supergiant star', 8, 121200, 17, false);
INSERT INTO public.star VALUES (6, 6, 'Vega', 'Hot birhgt star', 455, 9602, 2, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: mission_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mission_mission_id_seq', 3, true);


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
-- Name: mission mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_name_key UNIQUE (name);


--
-- Name: mission mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_pkey PRIMARY KEY (mission_id);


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

