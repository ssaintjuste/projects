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
    name character varying(40) NOT NULL,
    type character varying(30),
    solar_mass numeric,
    description text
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
-- Name: habitable_place; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.habitable_place (
    galaxy_id integer,
    planet_id integer,
    star_id integer,
    moon_id integer,
    population bigint NOT NULL,
    life boolean NOT NULL,
    habitable_place_id character varying(40) NOT NULL,
    name character varying(40)
);


ALTER TABLE public.habitable_place OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(40) NOT NULL,
    mass numeric,
    composition character varying(20),
    year_discovered integer,
    planet_id integer,
    CONSTRAINT moon_composition_check CHECK (((composition)::text = ANY (ARRAY[('rocky'::character varying)::text, ('icy'::character varying)::text, ('rocky_icy'::character varying)::text, ('metal_rich'::character varying)::text])))
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    mass numeric,
    composition character varying(25),
    star_id integer,
    habitable boolean,
    CONSTRAINT planet_composition_check CHECK (((composition)::text = ANY (ARRAY[('terrestrial'::character varying)::text, ('gas_giant'::character varying)::text, ('ice_giant'::character varying)::text])))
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
    name character varying(40) NOT NULL,
    spectral_type character varying(30),
    mass numeric,
    temp_kelvin integer,
    galaxy_id integer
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

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'spiral', 1500000000000, 'Our home galaxy containing the Solar System');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'spiral', 1230000000000, 'Nearest large galaxy to the Milky Way');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'spiral', 50000000000, 'Third-largest member of the Local Group');
INSERT INTO public.galaxy VALUES (4, 'Sombrero Galaxy', 'spiral', 800000000000, 'Bright central bulge with prominent dust lane');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool Galaxy', 'spiral', 160000000000, 'Interacting spiral galaxy with a companion');
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'irregular', 13800000000, 'Satellite galaxy of the Milky Way');


--
-- Data for Name: habitable_place; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.habitable_place VALUES (1, 3, 3, 1, 7000000000, true, 'EARTH', NULL);
INSERT INTO public.habitable_place VALUES (1, 4, 1, 2, 0, false, 'MARS', NULL);
INSERT INTO public.habitable_place VALUES (1, 5, 1, 5, 0, false, 'JUPITER', NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1.0, 'rocky', 0, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 0.000000010659, 'rocky', 1877, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 0.0000000014762, 'rocky', 1877, 4);
INSERT INTO public.moon VALUES (4, 'Io', 0.015, 'rocky', 1610, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 0.008, 'icy', 1610, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 0.025, 'rocky_icy', 1610, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 0.018, 'rocky_icy', 1610, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 0.0225, 'icy', 1655, 6);
INSERT INTO public.moon VALUES (9, 'Rhea', 0.0004, 'icy', 1672, 6);
INSERT INTO public.moon VALUES (10, 'Iapetus', 0.0002, 'icy', 1671, 6);
INSERT INTO public.moon VALUES (11, 'Dione', 0.0003, 'icy', 1684, 6);
INSERT INTO public.moon VALUES (12, 'Triton', 0.0036, 'icy', 1846, 8);
INSERT INTO public.moon VALUES (13, 'Nereid', 0.00002, 'rocky', 1949, 8);
INSERT INTO public.moon VALUES (14, 'Charon', 0.00152, 'rocky', 1978, 9);
INSERT INTO public.moon VALUES (15, 'Hydra', 0.0000001, 'rocky', 2005, 9);
INSERT INTO public.moon VALUES (16, 'Nix', 0.00000009, 'rocky', 2005, 9);
INSERT INTO public.moon VALUES (17, 'Kerberos', 0.00000005, 'rocky', 2011, 9);
INSERT INTO public.moon VALUES (18, 'Styx', 0.00000004, 'rocky', 2012, 9);
INSERT INTO public.moon VALUES (19, 'Ariel', 0.00128, 'icy', 1851, 7);
INSERT INTO public.moon VALUES (20, 'Umbriel', 0.00127, 'icy', 1851, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0.055, 'terrestrial', 1, false);
INSERT INTO public.planet VALUES (2, 'Venus', 0.815, 'terrestrial', 1, false);
INSERT INTO public.planet VALUES (3, 'Earth', 1.0, 'terrestrial', 1, true);
INSERT INTO public.planet VALUES (4, 'Mars', 0.107, 'terrestrial', 1, false);
INSERT INTO public.planet VALUES (5, 'Jupiter', 317.8, 'gas_giant', 1, false);
INSERT INTO public.planet VALUES (6, 'Saturn', 95.2, 'gas_giant', 1, false);
INSERT INTO public.planet VALUES (7, 'Uranus', 14.5, 'ice_giant', 1, false);
INSERT INTO public.planet VALUES (8, 'Neptune', 17.1, 'ice_giant', 1, false);
INSERT INTO public.planet VALUES (9, 'Proxima b', 1.27, 'terrestrial', 2, false);
INSERT INTO public.planet VALUES (10, 'Alpha Centauri Bb', 1.1, 'terrestrial', 2, false);
INSERT INTO public.planet VALUES (11, 'Sirius b Planet X', 0.9, 'terrestrial', 2, false);
INSERT INTO public.planet VALUES (12, 'Betelgeuse I', 1200, 'gas_giant', 3, false);
INSERT INTO public.planet VALUES (13, 'Betelgeuse II', 900, 'gas_giant', 3, false);
INSERT INTO public.planet VALUES (14, 'Rigel Prime', 800, 'gas_giant', 4, false);
INSERT INTO public.planet VALUES (15, 'Rigel II', 650, 'gas_giant', 4, false);
INSERT INTO public.planet VALUES (16, 'Canopus I', 500, 'gas_giant', 5, false);
INSERT INTO public.planet VALUES (17, 'Canopus II', 450, 'gas_giant', 5, false);
INSERT INTO public.planet VALUES (18, 'Vega I', 2.3, 'terrestrial', 6, false);
INSERT INTO public.planet VALUES (19, 'Vega II', 3.1, 'terrestrial', 6, false);
INSERT INTO public.planet VALUES (20, 'Polaris I', 5.5, 'ice_giant', 6, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G2V', 1.0, 5778, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'M5.5V', 0.122, 3042, 1);
INSERT INTO public.star VALUES (3, 'Sirius A', 'A1V', 2.02, 9940, 2);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'M2I', 11.6, 3500, 3);
INSERT INTO public.star VALUES (5, 'Rigel', 'B8I', 21.0, 12100, 4);
INSERT INTO public.star VALUES (6, 'Canopus', 'A9II', 8.0, 7350, 5);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 21, true);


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
-- Name: habitable_place habitable_place_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.habitable_place
    ADD CONSTRAINT habitable_place_moon_id_key UNIQUE (moon_id);


--
-- Name: habitable_place habitable_place_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.habitable_place
    ADD CONSTRAINT habitable_place_pkey PRIMARY KEY (habitable_place_id);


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
-- Name: habitable_place habitable_place_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.habitable_place
    ADD CONSTRAINT habitable_place_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: habitable_place habitable_place_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.habitable_place
    ADD CONSTRAINT habitable_place_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: habitable_place habitable_place_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.habitable_place
    ADD CONSTRAINT habitable_place_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: habitable_place habitable_place_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.habitable_place
    ADD CONSTRAINT habitable_place_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

