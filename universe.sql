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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    orbital_period_years numeric(8,2),
    discovered_by text,
    is_periodic boolean,
    perihelion_distance_au integer
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    distance_ly numeric(10,2),
    num_stars bigint,
    has_black_hole boolean,
    is_active boolean,
    description text,
    num_globular_clusters integer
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km numeric(10,2),
    orbital_period_days numeric(10,2),
    is_spherical boolean,
    has_atmosphere boolean,
    surface_temp_k integer,
    albedo_percent integer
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    radius_km numeric(12,2),
    orbital_period_days numeric(12,4),
    has_rings boolean,
    is_habitable boolean,
    num_moons integer,
    surface_pressure_bar integer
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type character varying(50) NOT NULL,
    mass_solar numeric(6,2),
    temperature_k integer,
    is_visible boolean,
    num_planets_detected integer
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 75.32, 'Edmond Halley', true, NULL);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 2533.00, 'Alan Hale and Thomas Bopp', true, NULL);
INSERT INTO public.comet VALUES (3, 'NEOWISE', 6770.00, 'NEOWISE mission', true, NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0.00, 100000000000, true, true, 'Our home galaxy', 150);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2537000.00, 1000000000000, true, true, 'Nearest major galaxy', 450);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 2730000.00, 40000000000, false, true, 'Member of Local Group', 60);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Spiral', 29300000.00, 100000000000, true, false, 'Bright nucleus and large central bulge', 120);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 23000000.00, 100000000000, true, true, 'Famous interacting galaxy', 80);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 'Spiral', 21000000.00, 100000000000, false, true, 'Face-on spiral galaxy', 70);
INSERT INTO public.galaxy VALUES (7, 'Centaurus A', 'Lenticular', 13000000.00, 100000000000, true, true, 'Strong radio source', 200);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3474.80, 27.30, true, false, 220, NULL);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22.40, 0.32, false, false, 233, NULL);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12.40, 1.26, false, false, 233, NULL);
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643.20, 1.77, true, true, 130, NULL);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3121.60, 3.55, true, true, 102, NULL);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268.20, 7.15, true, true, 110, NULL);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4820.60, 16.69, true, true, 134, NULL);
INSERT INTO public.moon VALUES (8, 'Mimas', 6, 396.40, 0.94, true, false, 64, NULL);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 504.20, 1.37, true, true, 75, NULL);
INSERT INTO public.moon VALUES (10, 'Tethys', 6, 1062.20, 1.89, true, false, 86, NULL);
INSERT INTO public.moon VALUES (11, 'Dione', 6, 1122.80, 2.74, true, false, 87, NULL);
INSERT INTO public.moon VALUES (12, 'Rhea', 6, 1527.60, 4.52, true, false, 76, NULL);
INSERT INTO public.moon VALUES (13, 'Titan', 6, 5149.50, 15.95, true, true, 93, NULL);
INSERT INTO public.moon VALUES (14, 'Hyperion', 6, 270.00, 21.28, false, false, 93, NULL);
INSERT INTO public.moon VALUES (15, 'Iapetus', 6, 1468.60, 79.33, true, false, 113, NULL);
INSERT INTO public.moon VALUES (16, 'Phoebe', 6, 213.00, 550.50, false, false, 75, NULL);
INSERT INTO public.moon VALUES (17, 'Titania', 7, 1577.80, 8.71, true, false, 70, NULL);
INSERT INTO public.moon VALUES (18, 'Oberon', 7, 1522.80, 13.46, true, false, 70, NULL);
INSERT INTO public.moon VALUES (19, 'Umbriel', 7, 1169.40, 4.14, true, false, 75, NULL);
INSERT INTO public.moon VALUES (20, 'Ariel', 7, 1157.80, 2.52, true, false, 60, NULL);
INSERT INTO public.moon VALUES (21, 'Miranda', 7, 471.60, 1.41, false, false, 60, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 2439.70, 87.9700, false, false, 0, NULL);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 6051.80, 224.7000, false, false, 0, NULL);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 6371.00, 365.2600, false, true, 1, NULL);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 3389.50, 686.9800, false, false, 2, NULL);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 69911.00, 4332.5900, true, false, 95, NULL);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 58232.00, 10759.2200, true, false, 146, NULL);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', 25362.00, 30688.5000, true, false, 27, NULL);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 24622.00, 60195.0000, true, false, 14, NULL);
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 'Terrestrial', 7100.00, 11.1860, false, true, 0, NULL);
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 'Super-Earth', 9500.00, 1928.0000, false, false, 1, NULL);
INSERT INTO public.planet VALUES (11, 'Rigel b', 4, 'Gas Giant', 75000.00, 1250.0000, false, false, 3, NULL);
INSERT INTO public.planet VALUES (12, 'Betelgeuse b', 3, 'Gas Giant', 88000.00, 2200.0000, false, false, 0, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 1.00, 5778, true, 9);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5Ve', 0.12, 3042, false, 0);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'M1-2Ia-Iab', 11.60, 3600, true, 6);
INSERT INTO public.star VALUES (4, 'Rigel', 1, 'B8Ia', 21.00, 12100, true, 7);
INSERT INTO public.star VALUES (5, 'Andromeda Star 1', 2, 'F5V', 1.30, 6500, false, 10);
INSERT INTO public.star VALUES (6, 'Triangulum Star A', 3, 'K0III', 2.10, 4750, false, 2);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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

