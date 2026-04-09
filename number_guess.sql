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

DROP DATABASE guessing_game;
--
-- Name: guessing_game; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE guessing_game WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE guessing_game OWNER TO freecodecamp;

\connect guessing_game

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
    name character varying(22) NOT NULL,
    games_played integer,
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

INSERT INTO public.users VALUES (1, 'user_1775754415980', 0, 0);
INSERT INTO public.users VALUES (2, 'user_1775754415979', 0, 0);
INSERT INTO public.users VALUES (3, 'Matias', 0, 0);
INSERT INTO public.users VALUES (4, 'Nico', 0, 0);
INSERT INTO public.users VALUES (5, 'user_1775754648673', 0, 0);
INSERT INTO public.users VALUES (6, 'user_1775754648672', 0, 0);
INSERT INTO public.users VALUES (7, 'Juan', 0, 0);
INSERT INTO public.users VALUES (8, 'user_1775755598506', 1, 996);
INSERT INTO public.users VALUES (9, 'user_1775755598505', 1, 921);
INSERT INTO public.users VALUES (10, 'user_1775755618427', 1, 252);
INSERT INTO public.users VALUES (11, 'user_1775755618426', 1, 993);
INSERT INTO public.users VALUES (12, 'user_1775756141371', 1, 436);
INSERT INTO public.users VALUES (13, 'user_1775756141370', 1, 827);
INSERT INTO public.users VALUES (15, 'user_1775757529171', 2, 351);
INSERT INTO public.users VALUES (14, 'user_1775757529172', 5, 14);
INSERT INTO public.users VALUES (17, 'user_1775757592226', 2, 272);
INSERT INTO public.users VALUES (16, 'user_1775757592227', 5, 202);
INSERT INTO public.users VALUES (19, 'user_1775757783504', 2, 785);
INSERT INTO public.users VALUES (18, 'user_1775757783505', 5, 39);
INSERT INTO public.users VALUES (21, 'user_1775757817971', 2, 513);
INSERT INTO public.users VALUES (20, 'user_1775757817972', 5, 3);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 21, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (name);


--
-- PostgreSQL database dump complete
--

