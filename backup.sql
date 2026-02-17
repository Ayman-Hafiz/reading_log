--
-- PostgreSQL database dump
--

\restrict a22UrCgafbN326nbpyds2ThEpNhEeCxmojxgoIg0gdGMzu5UbGm8BQS69F8VgPZ

-- Dumped from database version 18.1 (Debian 18.1-1.pgdg13+2)
-- Dumped by pg_dump version 18.1

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: authors; Type: TABLE; Schema: public; Owner: Ayman
--

CREATE TABLE public.authors (
    author_id integer NOT NULL,
    first_name text NOT NULL,
    last_name text NOT NULL
);


ALTER TABLE public.authors OWNER TO "Ayman";

--
-- Name: authors_author_id_seq; Type: SEQUENCE; Schema: public; Owner: Ayman
--

CREATE SEQUENCE public.authors_author_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.authors_author_id_seq OWNER TO "Ayman";

--
-- Name: authors_author_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: Ayman
--

ALTER SEQUENCE public.authors_author_id_seq OWNED BY public.authors.author_id;


--
-- Name: books; Type: TABLE; Schema: public; Owner: Ayman
--

CREATE TABLE public.books (
    isbn_13 character varying(20) NOT NULL,
    title text NOT NULL,
    pages integer NOT NULL,
    publication_date date NOT NULL,
    author_id integer NOT NULL,
    genre_id integer NOT NULL,
    platform_id integer NOT NULL,
    book_id integer NOT NULL
);


ALTER TABLE public.books OWNER TO "Ayman";

--
-- Name: books_book_id_seq; Type: SEQUENCE; Schema: public; Owner: Ayman
--

CREATE SEQUENCE public.books_book_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.books_book_id_seq OWNER TO "Ayman";

--
-- Name: books_book_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: Ayman
--

ALTER SEQUENCE public.books_book_id_seq OWNED BY public.books.book_id;


--
-- Name: genres; Type: TABLE; Schema: public; Owner: Ayman
--

CREATE TABLE public.genres (
    genre_id integer NOT NULL,
    genre_name text NOT NULL
);


ALTER TABLE public.genres OWNER TO "Ayman";

--
-- Name: genres_genre_id_seq; Type: SEQUENCE; Schema: public; Owner: Ayman
--

CREATE SEQUENCE public.genres_genre_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.genres_genre_id_seq OWNER TO "Ayman";

--
-- Name: genres_genre_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: Ayman
--

ALTER SEQUENCE public.genres_genre_id_seq OWNED BY public.genres.genre_id;


--
-- Name: platform; Type: TABLE; Schema: public; Owner: Ayman
--

CREATE TABLE public.platform (
    platform_id integer NOT NULL,
    book_platform text NOT NULL
);


ALTER TABLE public.platform OWNER TO "Ayman";

--
-- Name: platform_platform_id_seq; Type: SEQUENCE; Schema: public; Owner: Ayman
--

CREATE SEQUENCE public.platform_platform_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.platform_platform_id_seq OWNER TO "Ayman";

--
-- Name: platform_platform_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: Ayman
--

ALTER SEQUENCE public.platform_platform_id_seq OWNED BY public.platform.platform_id;


--
-- Name: reading_log; Type: TABLE; Schema: public; Owner: Ayman
--

CREATE TABLE public.reading_log (
    log_id integer NOT NULL,
    book_id integer NOT NULL,
    date_started date NOT NULL,
    date_read date NOT NULL,
    rating integer NOT NULL
);


ALTER TABLE public.reading_log OWNER TO "Ayman";

--
-- Name: reading_log_log_id_seq; Type: SEQUENCE; Schema: public; Owner: Ayman
--

CREATE SEQUENCE public.reading_log_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reading_log_log_id_seq OWNER TO "Ayman";

--
-- Name: reading_log_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: Ayman
--

ALTER SEQUENCE public.reading_log_log_id_seq OWNED BY public.reading_log.log_id;


--
-- Name: authors author_id; Type: DEFAULT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.authors ALTER COLUMN author_id SET DEFAULT nextval('public.authors_author_id_seq'::regclass);


--
-- Name: books book_id; Type: DEFAULT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.books ALTER COLUMN book_id SET DEFAULT nextval('public.books_book_id_seq'::regclass);


--
-- Name: genres genre_id; Type: DEFAULT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.genres ALTER COLUMN genre_id SET DEFAULT nextval('public.genres_genre_id_seq'::regclass);


--
-- Name: platform platform_id; Type: DEFAULT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.platform ALTER COLUMN platform_id SET DEFAULT nextval('public.platform_platform_id_seq'::regclass);


--
-- Name: reading_log log_id; Type: DEFAULT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.reading_log ALTER COLUMN log_id SET DEFAULT nextval('public.reading_log_log_id_seq'::regclass);


--
-- Data for Name: authors; Type: TABLE DATA; Schema: public; Owner: Ayman
--

COPY public.authors (author_id, first_name, last_name) FROM stdin;
1	Mo	Gawdat 
2	Cal	Newport 
3	Asako	Yuzuki 
4	Brian	P. Morgan
5	Charles	Duhigg 
6	Frank	Herbert 
7	Tim	S. Grover
8	Timothy	Gallwey 
9	David	Goggins 
10	Mark	Divine 
11	Adam	Gazzaley 
12	James	Montague 
13	Matt	Fitzgerald 
14	Ryan	Holiday 
15	Brian	Tracy 
16	Amishi	P. 
17	Sarah	Harvey 
18	Ali	Abdaal 
19	Anders	Ericsson 
20	Simon	Sinek 
21	Tiago	Forte 
22	Anna	Lembke 
23	Thomas	Erikson 
24	Bent	Flyvbjerg 
25	Benedict	Carey 
26	John	Doerr 
27	Chris	Paul 
28	Kobe	Bryant 
29	Brianna	Wiest 
30	Richard	Bach 
31	John	Wooden 
32	Pavel	Tsatsouline 
33	Miyamoto	Musashi 
34	Dan	Charnas 
35	Shane	Parrish 
36	James	Kerr 
37	Walter	Isaacson 
38	Steve	Wozniak 
39	Sonke	Ahrens 
40	Andrew	Hunter 
41	Donella	H. Meadows
42	Hector	Garcia 
43	Robert	Greene 
44	Mihaly 	Czikszentmihalyi
\.


--
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: Ayman
--

COPY public.books (isbn_13, title, pages, publication_date, author_id, genre_id, platform_id, book_id) FROM stdin;
978-1509809936	Solve for Happy	368	2017-03-23	1	1	1	1
978-0241652916	Slow Productivity	256	2024-03-07	2	2	1	2
978-0008511715	Butter	448	2024-02-29	3	3	2	3
978-1394369157	The 12 Week Year	208	2013-06-21	4	2	1	4
978-1847943644	Supercommunicators	320	2024-02-20	5	4	1	5
978-0340960196	Dune	592	2015-07-16	6	3	1	6
978-1473655324	Dune Messiah	304	2017-06-01	6	3	1	7
978-1473233782	Children of Dune	432	2021-01-28	6	3	1	8
978-1476714202	Relentless	272	2014-03-11	7	4	3	9
978-1398501942	Winning	240	2022-04-28	7	4	1	10
978-1035047925	The Inner Game of Tennis	192	1997-05-27	8	4	1	11
978-1544512273	Can't Hurt Me	366	2018-04-12	9	4	1	12
978-1508730514	Unbeatable Mind	236	2015-02-24	10	4	1	13
978-1544534077	Never Finished	312	2022-12-24	9	4	1	14
978-0262534437	The Distracted Mind	304	2016-10-21	11	1	1	15
978-0349411903	Deep Work	305	2016-01-05	2	2	1	16
978-1472923103	The Billionaires Club	312	2017-08-24	12	5	1	17
978-0738218977	The Endurance Diet	296	2016-12-27	13	5	1	18
978-1781251492	The Obstacle is the Way	201	2014-05-01	14	4	1	19
978-1444765427	Eat That Frog	144	2013-01-31	15	2	1	20
978-0349424958	Peak Mind	368	2021-10-19	16	1	1	21
978-1529005356	Kaizen	272	2019-09-10	17	2	3	22
978-1847943750	Feel Good Productivity	304	2023-12-28	18	2	1	23
978-0099598473	Peak	307	2016-04-05	19	4	1	24
978-1405977593	Start With Why	256	2011-10-06	20	4	1	25
978-1800812222	Building a Second Brain	272	2022-06-14	21	2	1	26
978-1800819542	The Para Method	206	2023-08-15	21	2	1	27
978-1472294159	Dopamine Nation	304	2023-01-19	22	1	1	28
978-1785042188	Surrounded by Idiots	304	2019-07-30	23	1	1	29
978-1035018956	How Big Things Get Done	304	2023-02-16	24	2	1	30
978-1447286349	How We Learn	274	2014-11-09	25	2	1	31
978-0241348482	Measure What Matters	320	2018-04-26	26	2	1	32
978-1250358400	Sixty-One: Life Lessons from Papa, On and Off the Court	336	2023-06-20	27	6	1	33
978-0374201234	The Mamba Mentality	208	2020-03-02	28	6	3	34
978-1949759228	The Mountain is You	248	2020-05-29	29	4	1	35
978-0006490340	Jonathan Livingston Seagull	96	2005-10-17	30	3	1	36
978-0800726256	Coach Wooden's Pyramid of Success	163	2009-08-14	31	4	1	37
978-0241453575	Digital Minimalism	304	2019-02-07	2	2	1	38
978-1788166287	Courage is Calling	304	2021-09-28	14	4	1	39
978-0938045281	Relax Into Stretch	152	2010-01-01	32	5	4	40
978-1788166348	Discipline is Destiny	344	2022-09-27	14	4	1	41
978-1590302484	The Book of Five Rings	166	2005-01-11	33	6	1	42
978-0241200339	Work Clean	304	2016-05-05	34	2	1	43
978-1529945737	The Great Mental Models	190	2018-12-01	35	4	1	44
978-1472103536	Legacy	224	2025-12-29	36	4	1	45
978-1408703748	Steve Jobs	592	2015-02-05	37	6	1	46
978-0755314089	iWoz	352	2007-08-09	38	6	1	47
978-0349411903	Deep Work	304	2016-01-05	2	2	1	48
978-8197022272	How to Take Smart Notes	188	2024-02-07	39	2	1	49
978-0201616224	The Pragmatic Programmer	352	1999-11-24	40	7	1	50
978-1603580557	Thinking in Systems	240	2017-07-20	41	4	1	51
978-1786330895	Ikigai	208	2017-09-07	42	4	1	52
978-1788166324	Right Thing, Right Now	368	2024-06-11	14	4	1	53
978-1781250914	Mastery	352	2012-11-19	43	4	1	54
978-0061339202	Flow	303	2008-07-01	44	4	2	55
\.


--
-- Data for Name: genres; Type: TABLE DATA; Schema: public; Owner: Ayman
--

COPY public.genres (genre_id, genre_name) FROM stdin;
1	Psychology
2	Productivity
3	Fiction
4	Self-Help
5	Sports
6	Autobiography
7	Software Development
\.


--
-- Data for Name: platform; Type: TABLE DATA; Schema: public; Owner: Ayman
--

COPY public.platform (platform_id, book_platform) FROM stdin;
1	Paperback
2	Kindle
3	Hardcover
4	Online
\.


--
-- Data for Name: reading_log; Type: TABLE DATA; Schema: public; Owner: Ayman
--

COPY public.reading_log (log_id, book_id, date_started, date_read, rating) FROM stdin;
1	1	2025-01-01	2025-01-31	4
2	2	2025-02-25	2025-03-02	4
3	3	2025-03-12	2025-03-26	4
4	4	2025-03-26	2025-03-29	5
5	5	2025-04-01	2025-04-07	5
6	6	2025-04-07	2025-04-19	5
7	7	2025-04-19	2025-04-20	5
8	8	2025-04-20	2025-05-19	5
9	9	2025-05-19	2025-06-19	5
10	10	2025-06-19	2025-06-25	5
11	11	2025-06-25	2025-06-29	4
12	12	2025-06-29	2025-07-08	5
13	13	2025-07-08	2025-07-13	4
14	14	2025-07-13	2025-07-17	5
15	15	2025-07-17	2025-07-24	4
16	16	2025-07-24	2025-07-25	5
17	17	2025-07-25	2025-08-03	5
18	18	2025-08-03	2025-08-13	5
19	19	2025-08-13	2025-08-18	5
20	20	2025-08-18	2025-08-18	5
21	21	2025-08-18	2025-08-25	5
22	22	2025-08-25	2025-08-29	4
23	23	2025-08-29	2025-09-03	4
24	24	2025-09-03	2025-09-09	5
25	25	2025-09-09	2025-09-30	4
26	26	2025-09-30	2025-11-06	5
27	27	2025-11-06	2025-11-10	5
28	28	2025-11-11	2025-11-15	5
29	29	2025-11-18	2025-11-19	5
30	30	2025-11-19	2025-11-20	5
31	31	2025-11-20	2025-11-22	5
32	32	2025-11-22	2025-11-28	4
33	33	2025-11-28	2025-12-01	5
34	34	2025-12-01	2025-12-02	5
35	35	2025-12-02	2025-12-06	4
36	36	2025-12-06	2025-12-09	5
37	37	2025-12-09	2025-12-10	5
38	38	2025-12-10	2025-12-16	5
39	39	2025-12-16	2025-12-19	5
40	40	2025-12-21	2025-12-21	5
41	41	2025-12-21	2025-12-21	5
42	42	2025-12-21	2025-12-22	4
43	43	2025-12-22	2025-12-27	5
44	44	2025-12-28	2025-12-29	5
45	45	2025-12-31	2025-12-31	4
46	46	2025-12-31	2026-01-09	5
47	47	2026-01-10	2026-01-12	5
48	48	2026-01-12	2026-01-17	5
49	49	2026-01-17	2026-01-21	4
50	50	2026-01-21	2026-01-27	3
51	51	2026-01-27	2026-01-30	4
52	52	2026-01-30	2026-01-31	5
53	53	2026-01-31	2026-02-05	4
54	54	2026-02-05	2026-02-15	5
\.


--
-- Name: authors_author_id_seq; Type: SEQUENCE SET; Schema: public; Owner: Ayman
--

SELECT pg_catalog.setval('public.authors_author_id_seq', 1, false);


--
-- Name: books_book_id_seq; Type: SEQUENCE SET; Schema: public; Owner: Ayman
--

SELECT pg_catalog.setval('public.books_book_id_seq', 1, false);


--
-- Name: genres_genre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: Ayman
--

SELECT pg_catalog.setval('public.genres_genre_id_seq', 1, false);


--
-- Name: platform_platform_id_seq; Type: SEQUENCE SET; Schema: public; Owner: Ayman
--

SELECT pg_catalog.setval('public.platform_platform_id_seq', 1, false);


--
-- Name: reading_log_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: Ayman
--

SELECT pg_catalog.setval('public.reading_log_log_id_seq', 1, false);


--
-- Name: authors authors_pkey; Type: CONSTRAINT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_pkey PRIMARY KEY (author_id);


--
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (book_id);


--
-- Name: genres genres_pkey; Type: CONSTRAINT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_pkey PRIMARY KEY (genre_id);


--
-- Name: platform platform_pkey; Type: CONSTRAINT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.platform
    ADD CONSTRAINT platform_pkey PRIMARY KEY (platform_id);


--
-- Name: reading_log reading_log_pkey; Type: CONSTRAINT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.reading_log
    ADD CONSTRAINT reading_log_pkey PRIMARY KEY (log_id);


--
-- Name: books books_author_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_author_id_fkey FOREIGN KEY (author_id) REFERENCES public.authors(author_id);


--
-- Name: books books_genre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_genre_id_fkey FOREIGN KEY (genre_id) REFERENCES public.genres(genre_id);


--
-- Name: books books_platform_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_platform_id_fkey FOREIGN KEY (platform_id) REFERENCES public.platform(platform_id);


--
-- Name: reading_log reading_log_book_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: Ayman
--

ALTER TABLE ONLY public.reading_log
    ADD CONSTRAINT reading_log_book_id_fkey FOREIGN KEY (book_id) REFERENCES public.books(book_id);


--
-- PostgreSQL database dump complete
--

\unrestrict a22UrCgafbN326nbpyds2ThEpNhEeCxmojxgoIg0gdGMzu5UbGm8BQS69F8VgPZ

