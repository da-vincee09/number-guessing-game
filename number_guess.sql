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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'user_1775029372048', 2, 94);
INSERT INTO public.users VALUES (1, 'user_1775029372049', 5, 152);
INSERT INTO public.users VALUES (18, 'user_1775030254473', 2, 94);
INSERT INTO public.users VALUES (34, 'user_1775030707502', 2, 344);
INSERT INTO public.users VALUES (4, 'user_1775029496790', 2, 20);
INSERT INTO public.users VALUES (17, 'user_1775030254474', 5, 153);
INSERT INTO public.users VALUES (3, 'user_1775029496791', 5, 40);
INSERT INTO public.users VALUES (33, 'user_1775030707503', 5, 87);
INSERT INTO public.users VALUES (6, 'user_1775029522813', 2, 359);
INSERT INTO public.users VALUES (20, 'user_1775030285571', 2, 325);
INSERT INTO public.users VALUES (5, 'user_1775029522814', 5, 230);
INSERT INTO public.users VALUES (19, 'user_1775030285572', 5, 192);
INSERT INTO public.users VALUES (8, 'user_1775029587437', 2, 13);
INSERT INTO public.users VALUES (7, 'user_1775029587438', 5, 73);
INSERT INTO public.users VALUES (36, 'user_1775031070011', 2, 89);
INSERT INTO public.users VALUES (10, 'user_1775029660778', 2, 600);
INSERT INTO public.users VALUES (22, 'user_1775030327814', 2, 420);
INSERT INTO public.users VALUES (9, 'user_1775029660779', 5, 140);
INSERT INTO public.users VALUES (21, 'user_1775030327815', 5, 261);
INSERT INTO public.users VALUES (12, 'user_1775030178791', 2, 381);
INSERT INTO public.users VALUES (35, 'user_1775031070012', 5, 620);
INSERT INTO public.users VALUES (11, 'user_1775030178792', 5, 161);
INSERT INTO public.users VALUES (24, 'user_1775030359545', 2, 23);
INSERT INTO public.users VALUES (14, 'user_1775030190543', 2, 43);
INSERT INTO public.users VALUES (13, 'user_1775030190544', 5, 126);
INSERT INTO public.users VALUES (23, 'user_1775030359546', 5, 371);
INSERT INTO public.users VALUES (16, 'user_1775030210238', 2, 142);
INSERT INTO public.users VALUES (38, 'user_1775031200886', 2, 369);
INSERT INTO public.users VALUES (15, 'user_1775030210239', 5, 534);
INSERT INTO public.users VALUES (26, 'user_1775030392857', 2, 210);
INSERT INTO public.users VALUES (37, 'user_1775031200887', 5, 320);
INSERT INTO public.users VALUES (25, 'user_1775030392858', 5, 50);
INSERT INTO public.users VALUES (28, 'user_1775030411944', 2, 746);
INSERT INTO public.users VALUES (27, 'user_1775030411945', 5, 228);
INSERT INTO public.users VALUES (30, 'user_1775030448149', 2, 127);
INSERT INTO public.users VALUES (29, 'user_1775030448150', 5, 25);
INSERT INTO public.users VALUES (32, 'user_1775030594887', 2, 147);
INSERT INTO public.users VALUES (31, 'user_1775030594888', 5, 87);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 38, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

