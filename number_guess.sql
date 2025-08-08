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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL,
    secret_number integer NOT NULL,
    played_at timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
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
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 538, 537, '2025-08-08 03:47:00.791252');
INSERT INTO public.games VALUES (2, 1, 47, 46, '2025-08-08 03:47:00.875806');
INSERT INTO public.games VALUES (3, 2, 557, 556, '2025-08-08 03:47:00.988733');
INSERT INTO public.games VALUES (4, 2, 59, 58, '2025-08-08 03:47:01.071479');
INSERT INTO public.games VALUES (5, 1, 832, 829, '2025-08-08 03:47:01.198892');
INSERT INTO public.games VALUES (6, 1, 790, 789, '2025-08-08 03:47:01.327363');
INSERT INTO public.games VALUES (7, 1, 112, 111, '2025-08-08 03:47:01.420961');
INSERT INTO public.games VALUES (8, 3, 137, 136, '2025-08-08 03:47:47.089318');
INSERT INTO public.games VALUES (9, 3, 752, 751, '2025-08-08 03:47:47.221186');
INSERT INTO public.games VALUES (10, 4, 955, 954, '2025-08-08 03:47:47.389341');
INSERT INTO public.games VALUES (11, 4, 355, 354, '2025-08-08 03:47:47.495233');
INSERT INTO public.games VALUES (12, 3, 479, 476, '2025-08-08 03:47:47.602069');
INSERT INTO public.games VALUES (13, 3, 98, 97, '2025-08-08 03:47:47.685567');
INSERT INTO public.games VALUES (14, 3, 553, 552, '2025-08-08 03:47:47.802865');
INSERT INTO public.games VALUES (15, 5, 59, 58, '2025-08-08 03:48:34.90478');
INSERT INTO public.games VALUES (16, 5, 564, 563, '2025-08-08 03:48:35.013905');
INSERT INTO public.games VALUES (17, 6, 730, 729, '2025-08-08 03:48:35.137253');
INSERT INTO public.games VALUES (18, 6, 354, 353, '2025-08-08 03:48:35.236962');
INSERT INTO public.games VALUES (19, 5, 297, 294, '2025-08-08 03:48:35.333247');
INSERT INTO public.games VALUES (20, 5, 760, 759, '2025-08-08 03:48:35.455787');
INSERT INTO public.games VALUES (21, 5, 286, 285, '2025-08-08 03:48:35.551138');
INSERT INTO public.games VALUES (22, 7, 119, 118, '2025-08-08 03:48:58.23574');
INSERT INTO public.games VALUES (23, 7, 665, 664, '2025-08-08 03:48:58.356283');
INSERT INTO public.games VALUES (24, 8, 912, 911, '2025-08-08 03:48:58.490457');
INSERT INTO public.games VALUES (25, 8, 247, 246, '2025-08-08 03:48:58.582955');
INSERT INTO public.games VALUES (26, 7, 220, 217, '2025-08-08 03:48:58.681958');
INSERT INTO public.games VALUES (27, 7, 167, 166, '2025-08-08 03:48:58.777735');
INSERT INTO public.games VALUES (28, 7, 977, 976, '2025-08-08 03:48:58.921527');


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1754639220659');
INSERT INTO public.users VALUES (2, 'user_1754639220658');
INSERT INTO public.users VALUES (3, 'user_1754639266977');
INSERT INTO public.users VALUES (4, 'user_1754639266976');
INSERT INTO public.users VALUES (5, 'user_1754639314811');
INSERT INTO public.users VALUES (6, 'user_1754639314810');
INSERT INTO public.users VALUES (7, 'user_1754639338142');
INSERT INTO public.users VALUES (8, 'user_1754639338141');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 28, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 8, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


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
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--


