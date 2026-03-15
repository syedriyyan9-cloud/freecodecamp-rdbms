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
    name character varying(30) NOT NULL,
    radius integer,
    area integer,
    volume numeric,
    description text,
    location text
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
    name character varying(30) NOT NULL,
    area integer,
    radius integer,
    volume numeric,
    description text,
    planet_id integer,
    location text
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
    name character varying(30),
    radius integer,
    area integer,
    volume numeric,
    description text,
    has_moon boolean NOT NULL,
    star_id integer NOT NULL,
    location text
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
-- Name: solar_system; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.solar_system (
    solar_system_id integer NOT NULL,
    num_of_planets integer NOT NULL,
    has_living_beings boolean,
    name character varying(30) NOT NULL,
    location text
);


ALTER TABLE public.solar_system OWNER TO freecodecamp;

--
-- Name: solar_system_ss_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.solar_system_ss_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.solar_system_ss_id_seq OWNER TO freecodecamp;

--
-- Name: solar_system_ss_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.solar_system_ss_id_seq OWNED BY public.solar_system.solar_system_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30),
    radius integer,
    area integer,
    volume numeric,
    description text,
    has_planet boolean NOT NULL,
    galaxy_id integer NOT NULL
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
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: solar_system solar_system_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system ALTER COLUMN solar_system_id SET DEFAULT nextval('public.solar_system_ss_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'milky way', 12, 141, 542.1, 'has several different solar systems', NULL);
INSERT INTO public.galaxy VALUES (2, 'andromeda', 7, 14, 432, 'near milky way', NULL);
INSERT INTO public.galaxy VALUES (3, 'kepler123', 18, 50, 5432.2, 'biggest in universe', NULL);
INSERT INTO public.galaxy VALUES (4, 'somerandom', 2, 41, 232, 'unkonwn', NULL);
INSERT INTO public.galaxy VALUES (5, 're123', 13, 32, 52.2, 'knowhere', NULL);
INSERT INTO public.galaxy VALUES (6, 'another one', 21, 25, 432.3, 'celestial body', NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'light', 1, 1, 1, 'light sky', 1, NULL);
INSERT INTO public.moon VALUES (21, 'a-1', 1, 1, 1, 'dark blue', 22, NULL);
INSERT INTO public.moon VALUES (22, 'b-2', 1, 1, 1, 'green', 23, NULL);
INSERT INTO public.moon VALUES (23, 'c-3', 2, 1, 2, 'red blue', 31, NULL);
INSERT INTO public.moon VALUES (24, 'd-4', 2, 2, 2, 'brown', 30, NULL);
INSERT INTO public.moon VALUES (25, 'e-5', 2, 2, 2, 'navy blue', 24, NULL);
INSERT INTO public.moon VALUES (26, 'f-5', 2, 3, 2, 'orange', 24, NULL);
INSERT INTO public.moon VALUES (27, 'g-6', 3, 3, 3, 'indigo', 25, NULL);
INSERT INTO public.moon VALUES (28, 'h-7', 3, 4, 3, 'violet', 25, NULL);
INSERT INTO public.moon VALUES (29, 'i-8', 4, 4, 4, 'purple', 26, NULL);
INSERT INTO public.moon VALUES (30, 'j-9', 2, 2, 2, 'megenta', 26, NULL);
INSERT INTO public.moon VALUES (31, 'k-10', 1, 1, 1, 'white green', 22, NULL);
INSERT INTO public.moon VALUES (32, 'l-2', 2, 2, 2, 'black orange', 24, NULL);
INSERT INTO public.moon VALUES (33, 'm-03', 1, 2, 1, 'red brown', 26, NULL);
INSERT INTO public.moon VALUES (34, 'w-98', 2, 3, 1, 'blue white', 27, NULL);
INSERT INTO public.moon VALUES (35, 'r-23', 1, 1, 1, 'blue', 28, NULL);
INSERT INTO public.moon VALUES (36, 's-43', 2, 2, 2, 'orange', 29, NULL);
INSERT INTO public.moon VALUES (37, 't-12', 1, 1, 1, 'red', 26, NULL);
INSERT INTO public.moon VALUES (38, 'v-33', 1, 1, 1, 'orange', 26, NULL);
INSERT INTO public.moon VALUES (39, 'ier-78', 2, 2, 2, 'cyan', 24, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'earth', 1, 2, 4, 'green and blue', true, 1, NULL);
INSERT INTO public.planet VALUES (22, 'mercury', 1, 1, 1, 'closest to sun', false, 1, NULL);
INSERT INTO public.planet VALUES (23, 'venus', 1, 2, 2, 'second closest to sun', false, 1, NULL);
INSERT INTO public.planet VALUES (24, 'mars', 1, 2, 3, 'red planet', true, 1, NULL);
INSERT INTO public.planet VALUES (25, 'jupiter', 3, 3, 4, 'massive red planet', true, 1, NULL);
INSERT INTO public.planet VALUES (26, 'Saturn', 4, 4, 4, 'has a ring around itself', true, 1, NULL);
INSERT INTO public.planet VALUES (27, 'neptune', 1, 1, 1, 'second last in solar system', false, 1, NULL);
INSERT INTO public.planet VALUES (28, 'Pluto', 1, 1, 1, 'last planet', true, 1, NULL);
INSERT INTO public.planet VALUES (29, 'b-123', 2, 3, 3, 'in a different galaxy', true, 9, NULL);
INSERT INTO public.planet VALUES (30, 'c-8902', 3, 3, 3, 'in a different solar system', true, 7, NULL);
INSERT INTO public.planet VALUES (31, 'd-122', 3, 2, 2, 'somewhere unknown', true, 6, NULL);
INSERT INTO public.planet VALUES (32, 'r-998', 3, 2, 4, 'bright red', true, 8, NULL);


--
-- Data for Name: solar_system; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.solar_system VALUES (1, 7, true, 'something1', 'random1');
INSERT INTO public.solar_system VALUES (2, 8, false, 'something2', 'random2');
INSERT INTO public.solar_system VALUES (3, 9, false, 'something3', 'random3');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'red drawf', 2, 5, 12, 'is red in color', true, 1);
INSERT INTO public.star VALUES (5, 'bright yellow', 1, 2, 5, 'shines very brightly', false, 2);
INSERT INTO public.star VALUES (6, 'some blue', 2, 3, 4, 'has blue color', true, 3);
INSERT INTO public.star VALUES (7, 'yellow red', 1, 3, 5, 'red and yellow', false, 4);
INSERT INTO public.star VALUES (8, 'red and orange', 3, 2, 1, 'orange like orange', true, 5);
INSERT INTO public.star VALUES (9, 'white spec', 2, 4, 5, 'very bright', false, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 39, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 32, true);


--
-- Name: solar_system_ss_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.solar_system_ss_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 9, true);


--
-- Name: galaxy galaxy_location_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_location_key UNIQUE (location);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_location_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_location_key UNIQUE (location);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_location_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_location_key UNIQUE (location);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: solar_system solar_system_location_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_location_key UNIQUE (location);


--
-- Name: solar_system solar_system_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_pkey PRIMARY KEY (solar_system_id);


--
-- Name: star star_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_key UNIQUE (galaxy_id);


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

