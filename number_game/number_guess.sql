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
    best_score integer DEFAULT 0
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

INSERT INTO public.users VALUES (26, 'test1', 3, 8);
INSERT INTO public.users VALUES (65, 'user_1796706691516', 5, 10);
INSERT INTO public.users VALUES (28, 'user_1796705648479', 2, 27);
INSERT INTO public.users VALUES (44, 'user_1796706367370', 2, 121);
INSERT INTO public.users VALUES (27, 'user_1796705648480', 5, 98);
INSERT INTO public.users VALUES (43, 'user_1796706367371', 5, 15);
INSERT INTO public.users VALUES (30, 'user_1796705668549', 2, 681);
INSERT INTO public.users VALUES (29, 'user_1796705668550', 5, 418);
INSERT INTO public.users VALUES (46, 'user_1796706424673', 2, 269);
INSERT INTO public.users VALUES (32, 'user_1796705780698', 2, 721);
INSERT INTO public.users VALUES (68, 'user_1796706696472', 2, 441);
INSERT INTO public.users VALUES (31, 'user_1796705780699', 5, 243);
INSERT INTO public.users VALUES (45, 'user_1796706424674', 5, 135);
INSERT INTO public.users VALUES (34, 'user_1796705807273', 2, 421);
INSERT INTO public.users VALUES (67, 'user_1796706696473', 5, 51);
INSERT INTO public.users VALUES (33, 'user_1796705807274', 5, 89);
INSERT INTO public.users VALUES (48, 'user_1796706457803', 2, 521);
INSERT INTO public.users VALUES (36, 'user_1796705824276', 2, 17);
INSERT INTO public.users VALUES (47, 'user_1796706457804', 5, 230);
INSERT INTO public.users VALUES (35, 'user_1796705824277', 5, 510);
INSERT INTO public.users VALUES (37, 'test2', 1, 11);
INSERT INTO public.users VALUES (39, 'user_1796706099314', 2, 746);
INSERT INTO public.users VALUES (70, 'user_1796706700376', 2, 728);
INSERT INTO public.users VALUES (38, 'user_1796706099315', 5, 252);
INSERT INTO public.users VALUES (40, '', 0, 0);
INSERT INTO public.users VALUES (50, 'user_1796706554137', 2, 506);
INSERT INTO public.users VALUES (42, 'user_1796706335972', 2, 80);
INSERT INTO public.users VALUES (49, 'user_1796706554138', 5, 50);
INSERT INTO public.users VALUES (41, 'user_1796706335973', 5, 365);
INSERT INTO public.users VALUES (69, 'user_1796706700377', 5, 381);
INSERT INTO public.users VALUES (52, 'user_1796706565595', 2, 307);
INSERT INTO public.users VALUES (51, 'user_1796706565596', 5, 454);
INSERT INTO public.users VALUES (72, 'user_1796706708691', 2, 169);
INSERT INTO public.users VALUES (54, 'user_1796706576629', 2, 226);
INSERT INTO public.users VALUES (71, 'user_1796706708692', 5, 21);
INSERT INTO public.users VALUES (53, 'user_1796706576630', 5, 65);
INSERT INTO public.users VALUES (56, 'user_1796706586718', 2, 545);
INSERT INTO public.users VALUES (55, 'user_1796706586719', 5, 85);
INSERT INTO public.users VALUES (74, 'user_1796706714979', 2, 839);
INSERT INTO public.users VALUES (58, 'user_1796706652463', 2, 156);
INSERT INTO public.users VALUES (73, 'user_1796706714980', 5, 133);
INSERT INTO public.users VALUES (57, 'user_1796706652464', 5, 193);
INSERT INTO public.users VALUES (60, 'user_1796706673818', 2, 100);
INSERT INTO public.users VALUES (76, 'user_1796706719828', 2, 222);
INSERT INTO public.users VALUES (59, 'user_1796706673819', 5, 87);
INSERT INTO public.users VALUES (75, 'user_1796706719829', 5, 18);
INSERT INTO public.users VALUES (62, 'user_1796706682092', 2, 210);
INSERT INTO public.users VALUES (61, 'user_1796706682093', 5, 9);
INSERT INTO public.users VALUES (64, 'user_1796706687917', 2, 6);
INSERT INTO public.users VALUES (78, 'user_1796706731052', 2, 617);
INSERT INTO public.users VALUES (63, 'user_1796706687918', 5, 285);
INSERT INTO public.users VALUES (77, 'user_1796706731053', 5, 382);
INSERT INTO public.users VALUES (66, 'user_1796706691515', 2, 587);
INSERT INTO public.users VALUES (80, 'user_1796706737265', 2, 492);
INSERT INTO public.users VALUES (79, 'user_1796706737266', 5, 319);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 80, true);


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

