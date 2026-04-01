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
-- Name: distance_from_earth; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.distance_from_earth (
    planet_id integer NOT NULL,
    name character varying NOT NULL,
    distance_in_km bigint,
    galaxy_id integer NOT NULL,
    distance_from_earth_id text NOT NULL
);


ALTER TABLE public.distance_from_earth OWNER TO freecodecamp;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying,
    description character varying,
    planet_count bigint NOT NULL,
    star_count bigint NOT NULL,
    galaxy_id integer NOT NULL,
    galaxy_type text NOT NULL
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
    name character varying,
    planet_count integer NOT NULL,
    has_life boolean NOT NULL,
    description text NOT NULL,
    moon_id integer NOT NULL,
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
    name character varying,
    description character varying,
    moon_count integer NOT NULL,
    diameter_in_km numeric NOT NULL,
    has_life boolean NOT NULL,
    planet_id integer NOT NULL,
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
    gas_composition character varying,
    colour text NOT NULL,
    description character varying,
    name character varying,
    star_id integer NOT NULL,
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
-- Data for Name: distance_from_earth; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.distance_from_earth VALUES (2, 'Mars', 78000000, 1, '1-2-Mars');
INSERT INTO public.distance_from_earth VALUES (3, 'Mercury', 155000000, 1, '1-3-Mercury');
INSERT INTO public.distance_from_earth VALUES (4, 'Venus', 41000000, 1, '1-4-Venus');
INSERT INTO public.distance_from_earth VALUES (5, 'Jupiter', 628000000, 1, '1-5-Jupiter');
INSERT INTO public.distance_from_earth VALUES (6, 'Saturn', 1200000000, 1, '1-6-Saturn');
INSERT INTO public.distance_from_earth VALUES (7, 'Uranus', 2600000000, 1, '1-7-Uranus');
INSERT INTO public.distance_from_earth VALUES (8, 'Neptune', 4300000000, 1, '1-8-Neptune');
INSERT INTO public.distance_from_earth VALUES (9, 'Pluto', 5200000000, 1, '1-9-Pluto');
INSERT INTO public.distance_from_earth VALUES (10, 'Eris', 1400000000, 1, '1-10-Eris');
INSERT INTO public.distance_from_earth VALUES (11, 'Haumea', 6400000000, 1, '1-11-Haumea');
INSERT INTO public.distance_from_earth VALUES (12, 'MakeMake', 6800000000, 1, '1-12-MakeMake');
INSERT INTO public.distance_from_earth VALUES (13, 'Ceres', 414000000, 1, '1-13-Ceres');
INSERT INTO public.distance_from_earth VALUES (14, 'Gonggong', 10700000000, 1, '1-14-Gonggong');
INSERT INTO public.distance_from_earth VALUES (15, 'Quaoar', 6500000000, 1, '1-15-Quaoar');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Milky Way', 'Our home galaxy, barred spiral with rich star-forming regions.', 300000000000, 100000000000, 1, 'Barred Spiral');
INSERT INTO public.galaxy VALUES ('Andromeda(M31)', 'Largest galaxy in the local group, approaching the Milky Way', 2000000000000, 1000000000000, 2, 'Spiral');
INSERT INTO public.galaxy VALUES ('Triangulum(M33)', 'Third largest in the local group with very active star formation.', 400000000000, 40000000000, 3, 'Spiral');
INSERT INTO public.galaxy VALUES ('Sombrero Galaxy(M104)', 'Bright nucleus and massive central bulge resembling a sombrero.', 800000000000, 80000000000, 4, 'Lenticular');
INSERT INTO public.galaxy VALUES ('Whirlpool Galaxy(M51)', 'Has a famous grand-design of a spiral interacting with a companion.', 300000000000, 30000000000, 5, 'Spiral');
INSERT INTO public.galaxy VALUES ('Large Magellanic Cloud(LMC)', 'Satellite galaxy of the Milky Way, rich in nebulae.', 100000000000, 10000000000, 6, 'Irregular');
INSERT INTO public.galaxy VALUES ('Small Magellanic Cloud(SMC)', 'Smaller companion to the LMC, tidally distorted.', 50000000000, 5000000000, 7, 'Irregular');
INSERT INTO public.galaxy VALUES ('Centaurus A (NGC 5128)', 'Peculliar elliptical galaxy with a supermassive black hole.', 1000000000000, 100000000000, 8, 'Elliptical');
INSERT INTO public.galaxy VALUES ('Messier 87(M87)', 'Giant elliptical galaxy with the first-imaged black hole.', 2000000000000, 1000000000000, 9, 'Elliptical');
INSERT INTO public.galaxy VALUES ('Pinwheel Galaxy(M101)', 'Large spiral with well-defined arms.', 1000000000000, 100000000000, 10, 'Spiral');
INSERT INTO public.galaxy VALUES ('Cartwheel Galaxy', 'Ring galaxy formed by a past collision', 500000000000, 50000000000, 11, 'Ring');
INSERT INTO public.galaxy VALUES ('NGC 1300', 'Classic barred spiral with a striking central bar.', 600000000000, 60000000000, 12, 'Barred Spiral');
INSERT INTO public.galaxy VALUES ('NGC 6744', 'Milky Way-like spiral galaxy', 1000000000000, 100000000000, 13, 'Spiral');
INSERT INTO public.galaxy VALUES ('IC1101', 'One of the largest known galaxies', 10000000000000, 10000000000000, 14, 'Supergiant Elliptical');
INSERT INTO public.galaxy VALUES ('NGC 4622', 'Backward spiral galaxy with unusual arm rotation.', 300000000000, 30000000000, 15, 'Spiral');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('The Moon', 1, false, 'Earths only natural setellite which stabilises our planets wobble.', 1, 1);
INSERT INTO public.moon VALUES ('Phobos', 1, false, 'The larger of Mars two moons, looks like a lumpy potato.', 2, 2);
INSERT INTO public.moon VALUES ('Deimos', 1, false, 'Smaller, smoother-looking moon orbiting far from Mars.', 3, 2);
INSERT INTO public.moon VALUES ('Ganvmede', 1, true, 'The largest moon in the solar system, even has its own magnetic field.', 4, 5);
INSERT INTO public.moon VALUES ('Titan', 1, true, 'The only moon with a thick atmospher and liquid lakes of methane.', 5, 6);
INSERT INTO public.moon VALUES ('Callisto', 1, true, 'Heavily cratered, possibly the oldest surface in the solar system.', 6, 5);
INSERT INTO public.moon VALUES ('Io', 1, false, 'The most Volcanically active body in the solar system', 7, 5);
INSERT INTO public.moon VALUES ('Europa', 1, true, 'An Icy shell covering a vast global saltwater ocean', 8, 5);
INSERT INTO public.moon VALUES ('Triton', 1, false, 'Orbits backward,aka retrograde, likely a captured Kuiper Belt object.', 9, 8);
INSERT INTO public.moon VALUES ('Titania', 1, false, 'The largest moon of Uranus, marked by massive canyons.', 10, 7);
INSERT INTO public.moon VALUES ('Rhea', 1, false, 'Second largest moon of Saturn, mostly covered of water ice.', 11, 6);
INSERT INTO public.moon VALUES ('Oberon', 1, false, 'Most distant of the large Uranian moons, heavily cratered.', 12, 7);
INSERT INTO public.moon VALUES ('Iapetus', 1, false, 'Two tonned yin-yang moon with a massive equatorial ridge', 13, 6);
INSERT INTO public.moon VALUES ('Charon', 1, false, 'So large that it and Pluto orbit a common center of gravity.', 14, 9);
INSERT INTO public.moon VALUES ('Umbriel', 1, false, 'The darkest of the Large Uranian moons.', 15, 7);
INSERT INTO public.moon VALUES ('Ariel', 1, false, 'Features some of the youngest surfaces among Uranus moons.', 16, 7);
INSERT INTO public.moon VALUES ('Dione', 1, false, 'Has bright wispy cliffs made of ice.', 17, 6);
INSERT INTO public.moon VALUES ('Tethys', 1, false, 'Features a giant crater (odysseus) and a massive canyon.', 18, 6);
INSERT INTO public.moon VALUES ('Enceladus', 1, true, 'Sprays water geysers into space from a subsurface ocean.', 19, 6);
INSERT INTO public.moon VALUES ('Miranda', 1, false, 'Has the most extreme and varied topography in the solar system.', 20, 7);
INSERT INTO public.moon VALUES ('Mimas', 1, false, 'Resembles the Death Star due to the massive Herschel crater.', 21, 6);
INSERT INTO public.moon VALUES ('Nereid', 1, false, 'Has one of the most eccentric(stretched) orbits of any moon.', 22, 8);
INSERT INTO public.moon VALUES ('Hyperion', 1, false, 'Sponge-like appearance, rotates chaotically.', 23, 6);
INSERT INTO public.moon VALUES ('Phoebe', 1, false, 'Dark, cratered moon believed to be a captured comet.', 24, 6);
INSERT INTO public.moon VALUES ('Amalthea', 1, false, 'An irregular, red moon orbiting very close to Jupiter.', 25, 5);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Earth', 'Only known planet to harbor life, surface covered in water.', 1, 12756, true, 1, 1);
INSERT INTO public.planet VALUES ('Mars', 'The Red Planet, home to the largest volcano, Olympus Mons.', 2, 6792, false, 2, 1);
INSERT INTO public.planet VALUES ('Mercury', 'Smallest planet, closest to the sun and heavily cratered', 0, 4879, false, 3, 1);
INSERT INTO public.planet VALUES ('Venus', 'Earths twin in size with an extremely hot and toxic atmosphere', 0, 12104, false, 4, 1);
INSERT INTO public.planet VALUES ('Jupiter', 'Largest planet known also for being a gas giant with a Great Red Spot', 101, 142984, false, 5, 1);
INSERT INTO public.planet VALUES ('Saturn', 'Famous for its extensive and beautiful ring system', 285, 120536, false, 6, 1);
INSERT INTO public.planet VALUES ('Uranus', 'It has an ice giant that rotates on its sides.', 28, 51118, false, 7, 1);
INSERT INTO public.planet VALUES ('Neptune', 'This is the blue iced giant with the strongest winds in the solar system.', 16, 49528, false, 8, 1);
INSERT INTO public.planet VALUES ('Pluto', 'This is the famous dwarf planet in the Kuiper Belt with only five moons.', 5, 2376, false, 9, 1);
INSERT INTO public.planet VALUES ('Eris', 'Its the massive dwarf planet whose discovery led to the reclassification of Pluto.', 1, 2326, false, 10, 1);
INSERT INTO public.planet VALUES ('Haumea', 'This is the Egg shaped dwarf planet that rotates extremely fast.', 2, 1632, false, 11, 1);
INSERT INTO public.planet VALUES ('Makemake', 'Reddish-brown dwarf planet located in the Kuiper Belt.', 1, 1430, false, 12, 1);
INSERT INTO public.planet VALUES ('Ceres', 'Largest object in the asteroid belt between Mars and Jupiter.', 0, 946, false, 13, 1);
INSERT INTO public.planet VALUES ('Gonggong', 'The large and distant dwarf planet candidate with a deep red surface.', 1, 1230, false, 14, 1);
INSERT INTO public.planet VALUES ('Quaoar', 'Kuiper Belt object with a small moon and a recently discovered ring.', 1, 1110, false, 15, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('74% hydrogen, 24% helium with traces of heavier elements.', 'Yellow-white', 'Main-sequence G-Type star, stable and middle-aged.', 'Sun(Sol)', 1, 1);
INSERT INTO public.star VALUES ('Mostly hydrogen & helium, enriched with carbon, oxygen, silicon.', 'Red', 'Red supergiant nearing the end of its life.', 'Betelgeuse', 2, 1);
INSERT INTO public.star VALUES ('Hydrogen, helium, small metallicity.', 'Blue-white', 'Brightest star in Earths sky, part of a binary system.', 'Sirius', 3, 1);
INSERT INTO public.star VALUES ('Hydrogen, helium, nitrogen and oxygen.', 'Blue', 'Massive blue supergiant, extremely luminous.', 'Rigel', 4, 1);
INSERT INTO public.star VALUES ('Hydrogen, helium.', 'Red', 'Closest star to the Sun, small red dwarf.', 'proxima Centauri', 5, 1);
INSERT INTO public.star VALUES ('Hydrogen, helium, carbon, oxygen', 'Blue-white', 'One of the most luminous stars visible to the naked eye.', 'Deneb', 6, 1);
INSERT INTO public.star VALUES ('Hydrogen, helium, heavy, ionised metals.', 'Blue', 'One of the moost massive known stars.', 'R136a1', 7, 6);
INSERT INTO public.star VALUES ('Hydrogen, helium, nitrogen.', 'Blue-white', 'Luminous blue variable star with dramatic brightness changes.', 'S Doradus', 8, 6);
INSERT INTO public.star VALUES ('Hydrogen, helium.', 'Yellow-white', 'Cephied variable used to measure distance to Andromeda.', 'V1 (Hubble Variable)', 9, 2);
INSERT INTO public.star VALUES ('Hydrogen, helium', 'Blue-white', 'Luminous blue variable star with strong stellar winds.', 'M33-Var C', 10, 3);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: distance_from_earth distance_from_earth_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.distance_from_earth
    ADD CONSTRAINT distance_from_earth_name_unique UNIQUE (name);


--
-- Name: distance_from_earth distance_from_earth_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.distance_from_earth
    ADD CONSTRAINT distance_from_earth_pkey PRIMARY KEY (distance_from_earth_id);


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
-- Name: star name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT name UNIQUE (name);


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
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: distance_from_earth distance_from_earth_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.distance_from_earth
    ADD CONSTRAINT distance_from_earth_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: distance_from_earth distance_from_earth_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.distance_from_earth
    ADD CONSTRAINT distance_from_earth_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

