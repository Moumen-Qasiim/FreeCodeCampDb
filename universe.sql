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
-- Name: climate; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.climate (
    climate_id integer NOT NULL,
    name character varying(40) NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.climate OWNER TO freecodecamp;

--
-- Name: climate_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.climate_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.climate_id_seq OWNER TO freecodecamp;

--
-- Name: climate_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.climate_id_seq OWNED BY public.climate.climate_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age numeric(35,5) NOT NULL,
    description text NOT NULL,
    explored boolean NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age integer NOT NULL,
    description text,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age integer NOT NULL,
    star_id integer NOT NULL,
    viable boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: plant_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.plant_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.plant_id_seq OWNER TO freecodecamp;

--
-- Name: plant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.plant_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age numeric(35,5) NOT NULL,
    dead boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: climate climate_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.climate ALTER COLUMN climate_id SET DEFAULT nextval('public.climate_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.plant_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: climate; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.climate VALUES (1, 'Temperate', 3);
INSERT INTO public.climate VALUES (2, 'Desert', 4);
INSERT INTO public.climate VALUES (3, 'Gas', 5);
INSERT INTO public.climate VALUES (4, 'Frozen', 8);
INSERT INTO public.climate VALUES (5, 'Tropical', 9);
INSERT INTO public.climate VALUES (6, 'Oceanic', 10);
INSERT INTO public.climate VALUES (7, 'Mild', 11);
INSERT INTO public.climate VALUES (8, 'Arid', 12);
INSERT INTO public.climate VALUES (9, 'Icy', 13);
INSERT INTO public.climate VALUES (10, 'Temperate', 14);
INSERT INTO public.climate VALUES (11, 'Hot', 15);
INSERT INTO public.climate VALUES (12, 'Temperate', 16);
INSERT INTO public.climate VALUES (13, 'Hot', 17);
INSERT INTO public.climate VALUES (14, 'Cold', 18);
INSERT INTO public.climate VALUES (15, 'Mild', 19);
INSERT INTO public.climate VALUES (16, 'Arid', 20);
INSERT INTO public.climate VALUES (17, 'Tropical', 21);
INSERT INTO public.climate VALUES (18, 'Temperate', 22);
INSERT INTO public.climate VALUES (19, 'Cold', 23);
INSERT INTO public.climate VALUES (20, 'Hot', 24);
INSERT INTO public.climate VALUES (21, 'Icy', 25);
INSERT INTO public.climate VALUES (22, 'Desert', 26);
INSERT INTO public.climate VALUES (23, 'Temperate', 27);
INSERT INTO public.climate VALUES (24, 'Frozen', 28);
INSERT INTO public.climate VALUES (25, 'Cold', 29);
INSERT INTO public.climate VALUES (26, 'Gas', 30);
INSERT INTO public.climate VALUES (27, 'Mild', 2);
INSERT INTO public.climate VALUES (28, 'Hot', 6);
INSERT INTO public.climate VALUES (29, 'Cold', 7);
INSERT INTO public.climate VALUES (30, 'Tropical', 1);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 10000.00000, 'Nearest major galaxy', true);
INSERT INTO public.galaxy VALUES (2, 'Milky Way', 13600.00000, 'Home galaxy of Earth', true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000.00000, 'Small spiral galaxy', true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 11000.00000, 'Spiral structure', false);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 9500.00000, 'Bright nucleus', false);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 9000.00000, 'Ring galaxy', false);
INSERT INTO public.galaxy VALUES (7, 'Messier81', 11800.00000, 'Bright spiral', true);
INSERT INTO public.galaxy VALUES (8, 'Messier82', 11700.00000, 'Starburst galaxy', true);
INSERT INTO public.galaxy VALUES (9, 'Black Eye', 9600.00000, 'Dark band of dust', false);
INSERT INTO public.galaxy VALUES (10, 'Pinwheel', 10800.00000, 'Face-on spiral', true);
INSERT INTO public.galaxy VALUES (11, 'CentaurusA', 9500.00000, 'Peculiar lenticular', true);
INSERT INTO public.galaxy VALUES (12, 'Tadpole', 8900.00000, 'Long tidal tail', false);
INSERT INTO public.galaxy VALUES (13, 'Sunflower', 9700.00000, 'Beautiful spiral', false);
INSERT INTO public.galaxy VALUES (14, 'Cigar', 9300.00000, 'High star formation', true);
INSERT INTO public.galaxy VALUES (15, 'Needle', 10200.00000, 'Edge-on spiral', true);
INSERT INTO public.galaxy VALUES (16, 'NGC1300', 12000.00000, 'Barred spiral', false);
INSERT INTO public.galaxy VALUES (17, 'NGC6744', 11500.00000, 'Large spiral', true);
INSERT INTO public.galaxy VALUES (18, 'IC342', 9500.00000, 'Hidden by dust', false);
INSERT INTO public.galaxy VALUES (19, 'NGC300', 8700.00000, 'Spiral in Sculptor', false);
INSERT INTO public.galaxy VALUES (20, 'Sculptor', 8600.00000, 'Dwarf galaxy', false);
INSERT INTO public.galaxy VALUES (21, 'Phoenix', 8800.00000, 'Irregular', false);
INSERT INTO public.galaxy VALUES (22, 'Pegasus', 9100.00000, 'Dwarf irregular', false);
INSERT INTO public.galaxy VALUES (23, 'LeoI', 8300.00000, 'Satellite galaxy', false);
INSERT INTO public.galaxy VALUES (24, 'LeoII', 8200.00000, 'Satellite galaxy', false);
INSERT INTO public.galaxy VALUES (25, 'Sagittarius', 8100.00000, 'Dwarf elliptical', true);
INSERT INTO public.galaxy VALUES (26, 'UrsaMinor', 8000.00000, 'Dwarf spheroidal', false);
INSERT INTO public.galaxy VALUES (27, 'Draco', 7900.00000, 'Dwarf spheroidal', false);
INSERT INTO public.galaxy VALUES (28, 'Fornax', 7700.00000, 'Dwarf elliptical', false);
INSERT INTO public.galaxy VALUES (29, 'Carina', 7600.00000, 'Small irregular', false);
INSERT INTO public.galaxy VALUES (30, 'Sextans', 7500.00000, 'Faint dwarf', false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 4500, 'Earth’s only natural satellite', 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 4500, 'Larger moon of Mars', 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 4500, 'Smaller moon of Mars', 4);
INSERT INTO public.moon VALUES (4, 'Europa', 4500, 'Icy moon of Jupiter', 5);
INSERT INTO public.moon VALUES (5, 'Ganymede', 4500, 'Largest moon in Solar System', 5);
INSERT INTO public.moon VALUES (6, 'Callisto', 4500, 'Heavily cratered surface', 5);
INSERT INTO public.moon VALUES (7, 'Io', 4500, 'Volcanically active', 5);
INSERT INTO public.moon VALUES (8, 'Titan', 4500, 'Has thick atmosphere', 6);
INSERT INTO public.moon VALUES (9, 'Rhea', 4500, 'Second largest Saturn moon', 6);
INSERT INTO public.moon VALUES (10, 'Iapetus', 4500, 'Two-toned coloration', 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', 4500, 'Subsurface ocean', 6);
INSERT INTO public.moon VALUES (12, 'Triton', 4500, 'Retrograde orbit moon of Neptune', 8);
INSERT INTO public.moon VALUES (13, 'Charon', 4500, 'Largest moon of Pluto', 8);
INSERT INTO public.moon VALUES (14, 'Kepler22BMoon1', 6000, 'Fictional moon', 10);
INSERT INTO public.moon VALUES (15, 'Kepler452BMoon1', 6000, 'Fictional moon', 11);
INSERT INTO public.moon VALUES (16, 'TRAPPIST1BMoon1', 7000, 'Fictional moon', 12);
INSERT INTO public.moon VALUES (17, 'TRAPPIST1CMoon1', 7000, 'Fictional moon', 13);
INSERT INTO public.moon VALUES (18, 'TRAPPIST1DMoon1', 7000, 'Fictional moon', 14);
INSERT INTO public.moon VALUES (19, 'TRAPPIST1EMoon1', 7000, 'Fictional moon', 15);
INSERT INTO public.moon VALUES (20, 'TRAPPIST1FMoon1', 7000, 'Fictional moon', 16);
INSERT INTO public.moon VALUES (21, 'TRAPPIST1GMoon1', 7000, 'Fictional moon', 17);
INSERT INTO public.moon VALUES (22, 'Gliese581GMoon1', 7600, 'Fictional moon', 18);
INSERT INTO public.moon VALUES (23, 'TauCetiEMoon1', 5800, 'Fictional moon', 19);
INSERT INTO public.moon VALUES (24, 'TauCetiFMoon1', 5800, 'Fictional moon', 20);
INSERT INTO public.moon VALUES (25, 'EpsilonEridaniBMoon1', 4000, 'Fictional moon', 21);
INSERT INTO public.moon VALUES (26, 'Kepler62FMoon1', 6000, 'Fictional moon', 22);
INSERT INTO public.moon VALUES (27, 'Kepler69CMoon1', 6000, 'Fictional moon', 23);
INSERT INTO public.moon VALUES (28, 'Ross128BMoon1', 9700, 'Fictional moon', 24);
INSERT INTO public.moon VALUES (29, 'LuytenBMoon1', 6000, 'Fictional moon', 25);
INSERT INTO public.moon VALUES (30, 'BarnardBMoon1', 7000, 'Fictional moon', 26);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4500, 1, false);
INSERT INTO public.planet VALUES (2, 'Venus', 4500, 1, false);
INSERT INTO public.planet VALUES (3, 'Earth', 4500, 1, true);
INSERT INTO public.planet VALUES (4, 'Mars', 4500, 1, false);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4500, 1, false);
INSERT INTO public.planet VALUES (6, 'Saturn', 4500, 1, false);
INSERT INTO public.planet VALUES (7, 'Uranus', 4500, 1, false);
INSERT INTO public.planet VALUES (8, 'Neptune', 4500, 1, false);
INSERT INTO public.planet VALUES (9, 'ProximaB', 4600, 2, true);
INSERT INTO public.planet VALUES (10, 'Kepler22B', 6000, 16, true);
INSERT INTO public.planet VALUES (11, 'Kepler452B', 6000, 17, true);
INSERT INTO public.planet VALUES (12, 'TRAPPIST1B', 7000, 19, true);
INSERT INTO public.planet VALUES (13, 'TRAPPIST1C', 7000, 19, true);
INSERT INTO public.planet VALUES (14, 'TRAPPIST1D', 7000, 19, true);
INSERT INTO public.planet VALUES (15, 'TRAPPIST1E', 7000, 19, true);
INSERT INTO public.planet VALUES (16, 'TRAPPIST1F', 7000, 19, true);
INSERT INTO public.planet VALUES (17, 'TRAPPIST1G', 7000, 19, true);
INSERT INTO public.planet VALUES (18, 'Gliese581G', 7600, 18, true);
INSERT INTO public.planet VALUES (19, 'TauCetiE', 5800, 15, true);
INSERT INTO public.planet VALUES (20, 'TauCetiF', 5800, 15, true);
INSERT INTO public.planet VALUES (21, 'EpsilonEridaniB', 4000, 14, false);
INSERT INTO public.planet VALUES (22, 'Kepler62F', 6000, 16, true);
INSERT INTO public.planet VALUES (23, 'Kepler69C', 6000, 16, true);
INSERT INTO public.planet VALUES (24, 'Ross128B', 9700, 20, true);
INSERT INTO public.planet VALUES (25, 'LuytenB', 6000, 12, true);
INSERT INTO public.planet VALUES (26, 'BarnardB', 7000, 13, false);
INSERT INTO public.planet VALUES (27, 'Wolf359B', 7000, 11, false);
INSERT INTO public.planet VALUES (28, 'AltairB', 1200, 7, false);
INSERT INTO public.planet VALUES (29, 'VegaB', 455, 6, false);
INSERT INTO public.planet VALUES (30, 'PolarisB', 7000, 8, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600.00000, false, 2);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4800.00000, false, 2);
INSERT INTO public.star VALUES (3, 'Sirius', 230.00000, false, 2);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 8000.00000, false, 2);
INSERT INTO public.star VALUES (5, 'Rigel', 8600.00000, false, 2);
INSERT INTO public.star VALUES (6, 'Vega', 455.00000, false, 2);
INSERT INTO public.star VALUES (7, 'Altair', 1200.00000, false, 2);
INSERT INTO public.star VALUES (8, 'Polaris', 7000.00000, false, 2);
INSERT INTO public.star VALUES (9, 'Deneb', 10000.00000, false, 2);
INSERT INTO public.star VALUES (10, 'Antares', 11000.00000, false, 2);
INSERT INTO public.star VALUES (11, 'Wolf359', 7000.00000, false, 2);
INSERT INTO public.star VALUES (12, 'Luyten726-8', 6000.00000, false, 2);
INSERT INTO public.star VALUES (13, 'BarnardsStar', 7000.00000, false, 2);
INSERT INTO public.star VALUES (14, 'EpsilonEridani', 4000.00000, false, 2);
INSERT INTO public.star VALUES (15, 'TauCeti', 5800.00000, false, 2);
INSERT INTO public.star VALUES (16, 'Kepler22', 6000.00000, false, 2);
INSERT INTO public.star VALUES (17, 'Kepler452', 6000.00000, false, 2);
INSERT INTO public.star VALUES (18, 'Gliese581', 7600.00000, false, 2);
INSERT INTO public.star VALUES (19, 'TRAPPIST1', 8000.00000, false, 2);
INSERT INTO public.star VALUES (20, 'Ross128', 9700.00000, false, 2);
INSERT INTO public.star VALUES (21, 'Mira', 12000.00000, true, 2);
INSERT INTO public.star VALUES (22, 'AlphaCentauriA', 6000.00000, false, 2);
INSERT INTO public.star VALUES (23, 'AlphaCentauriB', 6000.00000, false, 2);
INSERT INTO public.star VALUES (24, 'Arcturus', 7500.00000, false, 2);
INSERT INTO public.star VALUES (25, 'Aldebaran', 6400.00000, false, 2);
INSERT INTO public.star VALUES (26, 'Capella', 5000.00000, false, 2);
INSERT INTO public.star VALUES (27, 'Fomalhaut', 4400.00000, false, 2);
INSERT INTO public.star VALUES (28, 'Spica', 10000.00000, false, 2);
INSERT INTO public.star VALUES (29, 'Regulus', 9000.00000, false, 2);
INSERT INTO public.star VALUES (30, 'Castor', 3700.00000, false, 2);


--
-- Name: climate_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.climate_id_seq', 1, false);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 1, false);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 1, false);


--
-- Name: plant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.plant_id_seq', 1, false);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 1, false);


--
-- Name: climate climate_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.climate
    ADD CONSTRAINT climate_name_unique UNIQUE (climate_id);


--
-- Name: climate climate_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.climate
    ADD CONSTRAINT climate_pkey PRIMARY KEY (climate_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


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
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet plant_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT plant_name_key UNIQUE (name);


--
-- Name: planet plant_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT plant_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: climate climate_plant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.climate
    ADD CONSTRAINT climate_plant_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_plant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_plant_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet plant_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT plant_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_fk FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

