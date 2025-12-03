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
    name character varying(50) NOT NULL,
    type character varying(50),
    distance_light_years integer,
    mass_solar_masses numeric(100,4),
    diameter_light_years integer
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
    name character varying(50) NOT NULL,
    diameter_km integer,
    mass_kg numeric(100,4),
    orbital_period_days numeric(100,4),
    surface_temperature_k integer,
    planet_id integer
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
    name character varying(50) NOT NULL,
    mass_earth_masses numeric(100,4),
    radius_km integer,
    orbital_period_days numeric(100,4),
    is_alive boolean,
    is_visited boolean,
    star_id integer,
    planet_type_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_type_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_type_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_type_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    spectral_type text,
    mass_solar_massess numeric(100,4),
    radius_solar_radii numeric(100,4),
    temperature_kelvin integer,
    galaxy_id integer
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

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_type_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0, 150000000000000000000000000000000000000.0000, 100000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2537000, 300000000000000000000000000000000000000.0000, 220000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 3000000, 50000000000000000000000000000000000000.0000, 60000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Spiral', 23000000, 160000000000000000000000000000000000000.0000, 76000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Spiral', 29000000, 80000000000000000000000000000000000000.0000, 50000);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 'Spiral', 21000000, 90000000000000000000000000000000000000.0000, 170000);
INSERT INTO public.galaxy VALUES (7, 'Messier 81', 'Spiral', 12000000, 70000000000000000000000000000000000000.0000, 90000);
INSERT INTO public.galaxy VALUES (8, 'Messier 82', 'Irregular', 12000000, 20000000000000000000000000000000000000.0000, 37000);
INSERT INTO public.galaxy VALUES (9, 'NGC 1300', 'Barred Spiral', 61000000, 130000000000000000000000000000000000000.0000, 110000);
INSERT INTO public.galaxy VALUES (10, 'NGC 4414', 'Spiral', 62000000, 100000000000000000000000000000000000000.0000, 56000);
INSERT INTO public.galaxy VALUES (11, 'IC 1101', 'Elliptical', 1040000000, 1000000000000000000000000000000000000000.0000, 600000);
INSERT INTO public.galaxy VALUES (12, 'NGC 4993', 'Elliptical', 140000000, 90000000000000000000000000000000000000.0000, 23000);
INSERT INTO public.galaxy VALUES (13, 'Centaurus A', 'Elliptical', 13000000, 60000000000000000000000000000000000000.0000, 60000);
INSERT INTO public.galaxy VALUES (14, 'Large Magellanic Cloud', 'Irregular', 163000, 10000000000000000000000000000000000000.0000, 14000);
INSERT INTO public.galaxy VALUES (15, 'Small Magellanic Cloud', 'Irregular', 200000, 7000000000000000000000000000000000000.0000, 7000);
INSERT INTO public.galaxy VALUES (16, 'NGC 6744', 'Spiral', 30000000, 90000000000000000000000000000000000000.0000, 175000);
INSERT INTO public.galaxy VALUES (17, 'NGC 253', 'Spiral', 11000000, 50000000000000000000000000000000000000.0000, 70000);
INSERT INTO public.galaxy VALUES (18, 'NGC 300', 'Spiral', 6000000, 20000000000000000000000000000000000000.0000, 35000);
INSERT INTO public.galaxy VALUES (19, 'NGC 55', 'Irregular', 7000000, 15000000000000000000000000000000000000.0000, 30000);
INSERT INTO public.galaxy VALUES (20, 'NGC 2403', 'Spiral', 8000000, 30000000000000000000000000000000000000.0000, 65000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3474, 73420000000000000000000.0000, 27.3000, 220, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 22, 10800000000000.0000, 0.3190, 233, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 12, 2000000000000.0000, 1.2630, 233, 2);
INSERT INTO public.moon VALUES (4, 'Europa', 3121, 4799800000000000000000.0000, 3.5500, 102, 3);
INSERT INTO public.moon VALUES (5, 'Ganymede', 5268, 14819000000000000000000.0000, 7.1500, 110, 3);
INSERT INTO public.moon VALUES (6, 'Triton', 2706, 2140000000000000000000.0000, 5.8800, 38, 4);
INSERT INTO public.moon VALUES (7, 'Proxima-b-M1', 1500, 50000000000000.0000, 10.2000, 150, 5);
INSERT INTO public.moon VALUES (8, 'Proxima-b-M2', 800, 20000000000000.0000, 5.5000, 180, 5);
INSERT INTO public.moon VALUES (9, 'SiriusAb-M1', 2000, 70000000000000.0000, 20.1000, 130, 6);
INSERT INTO public.moon VALUES (10, 'SiriusAb-M2', 1200, 30000000000000.0000, 12.5000, 160, 6);
INSERT INTO public.moon VALUES (11, 'AlphaCenA1-M1', 900, 15000000000000.0000, 30.0000, 190, 7);
INSERT INTO public.moon VALUES (12, 'AlphaCenA1-M2', 600, 7000000000000.0000, 18.0000, 200, 7);
INSERT INTO public.moon VALUES (13, 'AlphaCenA2-M1', 1400, 45000000000000.0000, 50.0000, 170, 8);
INSERT INTO public.moon VALUES (14, 'AlphaCenA2-M2', 900, 21000000000000.0000, 28.0000, 180, 8);
INSERT INTO public.moon VALUES (15, 'AlphaCenB1-M1', 500, 3000000000000.0000, 12.0000, 210, 9);
INSERT INTO public.moon VALUES (16, 'AlphaCenB2-M1', 300, 1000000000000.0000, 8.0000, 220, 10);
INSERT INTO public.moon VALUES (17, 'Betelgeuse1-M1', 8000, 9000000000000000.0000, 200.0000, 1500, 11);
INSERT INTO public.moon VALUES (18, 'Triangulum1-M1', 2200, 60000000000000.0000, 40.0000, 140, 13);
INSERT INTO public.moon VALUES (19, 'NGC3001-M1', 1000, 20000000000000.0000, 25.0000, 150, 15);
INSERT INTO public.moon VALUES (20, 'IC1101-1-M1', 9000, 20000000000000000.0000, 300.0000, 2000, 20);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1.0000, 6371, 365.2500, true, true, 1, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 0.1100, 3389, 687.0000, false, true, 1, 1);
INSERT INTO public.planet VALUES (3, 'Jupiter', 317.8000, 69911, 4332.6000, false, true, 1, 2);
INSERT INTO public.planet VALUES (4, 'Neptune', 17.1000, 24622, 60190.0000, false, false, 1, 3);
INSERT INTO public.planet VALUES (5, 'Proxima b', 1.2700, 7110, 11.1800, false, false, 4, 1);
INSERT INTO public.planet VALUES (6, 'Sirius Ab', 5.1000, 12000, 400.0000, false, false, 5, 1);
INSERT INTO public.planet VALUES (7, 'AlphaCenA-1', 2.5000, 9000, 290.0000, false, false, 2, 5);
INSERT INTO public.planet VALUES (8, 'AlphaCenA-2', 8.0000, 15000, 430.0000, false, false, 2, 6);
INSERT INTO public.planet VALUES (9, 'AlphaCenB-1', 1.2000, 7000, 210.0000, false, false, 3, 1);
INSERT INTO public.planet VALUES (10, 'AlphaCenB-2', 0.8000, 6500, 180.0000, false, false, 3, 15);
INSERT INTO public.planet VALUES (11, 'Betelgeuse-1', 30.0000, 70000, 800.0000, false, false, 8, 16);
INSERT INTO public.planet VALUES (12, 'Betelgeuse-2', 10.0000, 40000, 500.0000, false, false, 8, 7);
INSERT INTO public.planet VALUES (13, 'Triangulum-1', 3.5000, 10000, 300.0000, false, false, 15, 5);
INSERT INTO public.planet VALUES (14, 'Triangulum-2', 1.9000, 8000, 200.0000, false, false, 16, 9);
INSERT INTO public.planet VALUES (15, 'NGC300-1', 2.2000, 7000, 250.0000, false, false, 13, 1);
INSERT INTO public.planet VALUES (16, 'NGC300-2', 4.6000, 11000, 450.0000, false, false, 14, 7);
INSERT INTO public.planet VALUES (17, 'Pinwheel-1', 9.0000, 20000, 600.0000, false, false, 19, 2);
INSERT INTO public.planet VALUES (18, 'Sombrero-1', 1.3000, 6500, 170.0000, false, false, 18, 1);
INSERT INTO public.planet VALUES (19, 'CentaurusA-1', 14.0000, 25000, 900.0000, false, false, 17, 8);
INSERT INTO public.planet VALUES (20, 'IC1101-1', 100.0000, 60000, 1200.0000, false, false, 20, 16);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES (1, 'Terrestrial', 'Rocky world with solid crust');
INSERT INTO public.planet_type VALUES (2, 'Gas Giant', 'Hydrogen/helium based giant');
INSERT INTO public.planet_type VALUES (3, 'Ice Giant', 'Dominated by volatile ices');
INSERT INTO public.planet_type VALUES (4, 'Dwarf Planet', 'Small planetary body');
INSERT INTO public.planet_type VALUES (5, 'Super-Earth', 'Rocky planet >2 Earth masses');
INSERT INTO public.planet_type VALUES (6, 'Mini-Neptune', 'Small gas-rich planet');
INSERT INTO public.planet_type VALUES (7, 'Hot Jupiter', 'Gas giant close to star');
INSERT INTO public.planet_type VALUES (8, 'Cold Gas Giant', 'Distant giant planet');
INSERT INTO public.planet_type VALUES (9, 'Ocean World', 'Planets fully covered by water');
INSERT INTO public.planet_type VALUES (10, 'Desert Planet', 'Dry rocky world');
INSERT INTO public.planet_type VALUES (11, 'Carbon Planet', 'Carbon-dominated geology');
INSERT INTO public.planet_type VALUES (12, 'Iron Planet', 'High metallic composition');
INSERT INTO public.planet_type VALUES (13, 'Lava Planet', 'Molten surface');
INSERT INTO public.planet_type VALUES (14, 'Habitable Planet', 'Earth-like conditions');
INSERT INTO public.planet_type VALUES (15, 'Sub-Earth', 'Small rocky planet');
INSERT INTO public.planet_type VALUES (16, 'Super-Jupiter', 'Very massive gas giant');
INSERT INTO public.planet_type VALUES (17, 'Puffy Planet', 'Low density gas planet');
INSERT INTO public.planet_type VALUES (18, 'Exotic Planet', 'Unusual chemistry');
INSERT INTO public.planet_type VALUES (19, 'Proto-Planet', 'Still forming');
INSERT INTO public.planet_type VALUES (20, 'Chthonian Planet', 'Evaporated gas giant core');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G2V', 1.0000, 1.0000, 5778, 1);
INSERT INTO public.star VALUES (2, 'Alpha Centauri A', 'G2V', 1.1000, 1.2200, 5790, 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri B', 'K1V', 0.9100, 0.8600, 5260, 1);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 'M5.5Ve', 0.1200, 0.1500, 3042, 1);
INSERT INTO public.star VALUES (5, 'Sirius A', 'A1V', 2.0600, 1.7100, 9940, 1);
INSERT INTO public.star VALUES (6, 'Vega', 'A0V', 2.1400, 2.3600, 9602, 1);
INSERT INTO public.star VALUES (7, 'Arcturus', 'K1.5III', 1.0800, 25.4000, 4286, 1);
INSERT INTO public.star VALUES (8, 'Betelgeuse', 'M2Iab', 20.0000, 950.0000, 3500, 1);
INSERT INTO public.star VALUES (9, 'Rigel', 'B8Ia', 18.0000, 78.9000, 11000, 1);
INSERT INTO public.star VALUES (10, 'Deneb', 'A2Ia', 19.0000, 200.0000, 8525, 1);
INSERT INTO public.star VALUES (11, 'Alpha Andromedae', 'B8IV', 4.0000, 3.4000, 13000, 2);
INSERT INTO public.star VALUES (12, 'Mirach', 'M0III', 2.5000, 100.0000, 3800, 2);
INSERT INTO public.star VALUES (13, 'NGC300-Star1', 'F3V', 1.4000, 1.5000, 6700, 18);
INSERT INTO public.star VALUES (14, 'NGC300-Star2', 'G9V', 0.8500, 0.9000, 5200, 18);
INSERT INTO public.star VALUES (15, 'Triangulum-Star1', 'B1V', 12.0000, 6.0000, 25000, 3);
INSERT INTO public.star VALUES (16, 'Triangulum-Star2', 'O7I', 40.0000, 20.0000, 35000, 3);
INSERT INTO public.star VALUES (17, 'CentaurusA-Star1', 'G0V', 1.0000, 1.0400, 5800, 13);
INSERT INTO public.star VALUES (18, 'Sombrero-Star1', 'K3V', 0.7500, 0.7000, 4900, 5);
INSERT INTO public.star VALUES (19, 'Pinwheel-Star1', 'A5V', 1.9000, 1.8000, 8200, 6);
INSERT INTO public.star VALUES (20, 'IC1101-Star1', 'G0Iab', 30.0000, 80.0000, 9000, 11);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 20, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 20, true);


--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 20, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 20, true);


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
-- Name: planet_type planet_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_name_key UNIQUE (name);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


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
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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

