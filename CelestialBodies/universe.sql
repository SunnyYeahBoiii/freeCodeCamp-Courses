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
-- Name: directory; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.directory (
    galaxy_id integer NOT NULL,
    star_id integer,
    planet_id integer,
    moon_id integer,
    empty_col boolean NOT NULL,
    directory_id integer NOT NULL,
    name character varying(100)
);


ALTER TABLE public.directory OWNER TO freecodecamp;

--
-- Name: directory_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.directory_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.directory_id_seq OWNER TO freecodecamp;

--
-- Name: directory_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.directory_id_seq OWNED BY public.directory.directory_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    distance_from_earth_in_light_years integer,
    age_in_million_years integer,
    has_life boolean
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
    description text,
    age_in_million_year numeric(1000,2),
    planet_id integer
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
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_million_years integer,
    star_id integer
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
    description text,
    galaxy_id integer,
    in_solar boolean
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
-- Name: directory directory_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.directory ALTER COLUMN directory_id SET DEFAULT nextval('public.directory_id_seq'::regclass);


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
-- Data for Name: directory; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.directory VALUES (1, NULL, 1, NULL, false, 1, NULL);
INSERT INTO public.directory VALUES (1, 1, NULL, NULL, false, 2, NULL);
INSERT INTO public.directory VALUES (1, NULL, NULL, 1, false, 3, NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'MILKKK!!', 26670, 13400, true);
INSERT INTO public.galaxy VALUES (2, 'Ursa Major III', 'Nearest galaxy to Earth', 33000, 11000, NULL);
INSERT INTO public.galaxy VALUES (3, 'Draco II', '2nd Nearest galaxy to Earth', 70100, 13500, NULL);
INSERT INTO public.galaxy VALUES (4, 'Tucana III', NULL, 22900, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Segue 1', NULL, 23000, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Sagittarius Dwarf Sphr SagDEG', NULL, 24000, NULL, NULL);
INSERT INTO public.galaxy VALUES (7, 'NGC 6822', NULL, NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'ZA MOON!', 4500.00, 1);
INSERT INTO public.moon VALUES (2, 'Titan', 'No DES', 100.00, 4);
INSERT INTO public.moon VALUES (3, 'Enceladus', 'No DES', 1000.00, 4);
INSERT INTO public.moon VALUES (4, 'Mimas', NULL, NULL, 4);
INSERT INTO public.moon VALUES (5, 'Dione', NULL, NULL, 4);
INSERT INTO public.moon VALUES (6, 'Iapetus', NULL, NULL, 4);
INSERT INTO public.moon VALUES (7, 'Tethys', NULL, NULL, 4);
INSERT INTO public.moon VALUES (8, 'Hyperion', NULL, NULL, 4);
INSERT INTO public.moon VALUES (9, 'Epimetheus', NULL, NULL, 4);
INSERT INTO public.moon VALUES (10, 'Telesto', NULL, NULL, 4);
INSERT INTO public.moon VALUES (11, 'Phoebe', NULL, NULL, 4);
INSERT INTO public.moon VALUES (12, 'Daphnis', NULL, NULL, 4);
INSERT INTO public.moon VALUES (13, 'Rhea', NULL, NULL, 4);
INSERT INTO public.moon VALUES (14, 'Paaliaq', NULL, NULL, 4);
INSERT INTO public.moon VALUES (15, 'Erriapus', NULL, NULL, 4);
INSERT INTO public.moon VALUES (16, 'Narvi', NULL, NULL, 4);
INSERT INTO public.moon VALUES (17, 'Ijiraq', NULL, NULL, 4);
INSERT INTO public.moon VALUES (18, 'Albiorix', NULL, NULL, 4);
INSERT INTO public.moon VALUES (19, 'Kiviuq', NULL, NULL, 4);
INSERT INTO public.moon VALUES (20, 'Mindilfari', NULL, NULL, 4);
INSERT INTO public.moon VALUES (21, 'Skathi', NULL, NULL, 4);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'We Living in It', true, true, 4600, 1);
INSERT INTO public.planet VALUES (2, 'Mercury', 'Closest to the Sun', NULL, true, 4500, 1);
INSERT INTO public.planet VALUES (3, 'Venus', '2nd Closest to the Sun', NULL, true, 600, 1);
INSERT INTO public.planet VALUES (4, 'Saturn', '2nd Largest in the Solar System', NULL, true, 4500, 1);
INSERT INTO public.planet VALUES (5, 'Proxima Centauri b', NULL, NULL, true, 4800, 2);
INSERT INTO public.planet VALUES (6, 'Proxima Centauri c', NULL, NULL, true, 4800, 2);
INSERT INTO public.planet VALUES (7, 'Proxima Centauri d', NULL, NULL, true, 4800, 2);
INSERT INTO public.planet VALUES (8, 'Barnard Star b', NULL, NULL, true, 10000, 5);
INSERT INTO public.planet VALUES (9, 'Luhman 16 b', NULL, NULL, true, 2000, 6);
INSERT INTO public.planet VALUES (10, 'Wolf 1061 b', NULL, NULL, true, 5000, 7);
INSERT INTO public.planet VALUES (11, 'Wolf 1061 c', NULL, NULL, true, 5000, 7);
INSERT INTO public.planet VALUES (12, 'Wolf 1061 d', NULL, NULL, true, 5000, 7);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'THE SUN', 'IS THE SUN?!?', 1, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'in Alpha Centauri System', 1, false);
INSERT INTO public.star VALUES (3, 'Rigil Kentaurus', 'in Alpha Centauri System', 1, false);
INSERT INTO public.star VALUES (4, 'Toliman', 'in Alpha Centauri System', 1, false);
INSERT INTO public.star VALUES (5, 'Barnard Star', 'Flare Star', 7, false);
INSERT INTO public.star VALUES (6, 'Luhman 16', 'nearest Brown Dwarfs', 1, false);
INSERT INTO public.star VALUES (7, 'Wolf 1061', NULL, 1, false);


--
-- Name: directory_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.directory_id_seq', 3, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: directory directory_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.directory
    ADD CONSTRAINT directory_id_key UNIQUE (directory_id);


--
-- Name: directory directory_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.directory
    ADD CONSTRAINT directory_pkey PRIMARY KEY (directory_id);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: directory directory_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.directory
    ADD CONSTRAINT directory_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: directory directory_moon_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.directory
    ADD CONSTRAINT directory_moon_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: directory directory_planet_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.directory
    ADD CONSTRAINT directory_planet_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: directory directory_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.directory
    ADD CONSTRAINT directory_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_orbit_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_orbit_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_orbit_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_orbit_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_in_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_in_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

