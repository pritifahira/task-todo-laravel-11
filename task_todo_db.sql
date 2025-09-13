--
-- PostgreSQL database dump
--

-- Dumped from database version 9.5.25
-- Dumped by pg_dump version 9.5.25

-- Started on 2025-09-13 16:37:23

SET statement_timeout = 0;
SET lock_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_with_oids = false;

--
-- TOC entry 186 (class 1259 OID 44615)
-- Name: cache; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO postgres;

--
-- TOC entry 187 (class 1259 OID 44623)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO postgres;

--
-- TOC entry 192 (class 1259 OID 44653)
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO postgres;

--
-- TOC entry 191 (class 1259 OID 44651)
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.failed_jobs_id_seq OWNER TO postgres;

--
-- TOC entry 2216 (class 0 OID 0)
-- Dependencies: 191
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- TOC entry 190 (class 1259 OID 44643)
-- Name: job_batches; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


ALTER TABLE public.job_batches OWNER TO postgres;

--
-- TOC entry 189 (class 1259 OID 44633)
-- Name: jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO postgres;

--
-- TOC entry 188 (class 1259 OID 44631)
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.jobs_id_seq OWNER TO postgres;

--
-- TOC entry 2217 (class 0 OID 0)
-- Dependencies: 188
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- TOC entry 182 (class 1259 OID 44581)
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- TOC entry 181 (class 1259 OID 44579)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.migrations_id_seq OWNER TO postgres;

--
-- TOC entry 2218 (class 0 OID 0)
-- Dependencies: 181
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 184 (class 1259 OID 44597)
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.password_reset_tokens (
    username character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO postgres;

--
-- TOC entry 193 (class 1259 OID 44666)
-- Name: positions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.positions (
    uuid uuid NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.positions OWNER TO postgres;

--
-- TOC entry 185 (class 1259 OID 44605)
-- Name: sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id uuid,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO postgres;

--
-- TOC entry 195 (class 1259 OID 44696)
-- Name: tasks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tasks (
    uuid uuid NOT NULL,
    user_id uuid NOT NULL,
    todo character varying(255) NOT NULL,
    start_date character varying(255),
    end_date character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.tasks OWNER TO postgres;

--
-- TOC entry 194 (class 1259 OID 44673)
-- Name: user_positions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_positions (
    uuid uuid NOT NULL,
    user_id uuid NOT NULL,
    position_id uuid NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.user_positions OWNER TO postgres;

--
-- TOC entry 183 (class 1259 OID 44587)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    uuid uuid NOT NULL,
    name character varying(255) NOT NULL,
    username character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 2040 (class 2604 OID 44656)
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- TOC entry 2039 (class 2604 OID 44636)
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- TOC entry 2038 (class 2604 OID 44584)
-- Name: id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 2199 (class 0 OID 44615)
-- Dependencies: 186
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache (key, value, expiration) FROM stdin;
priti fahira|127.0.0.1:timer	i:1757603758;	1757603758
priti fahira|127.0.0.1	i:1;	1757603758
\.


--
-- TOC entry 2200 (class 0 OID 44623)
-- Dependencies: 187
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- TOC entry 2205 (class 0 OID 44653)
-- Dependencies: 192
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- TOC entry 2219 (class 0 OID 0)
-- Dependencies: 191
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- TOC entry 2203 (class 0 OID 44643)
-- Dependencies: 190
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- TOC entry 2202 (class 0 OID 44633)
-- Dependencies: 189
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- TOC entry 2220 (class 0 OID 0)
-- Dependencies: 188
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- TOC entry 2195 (class 0 OID 44581)
-- Dependencies: 182
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2025_09_11_142909_create_positions_table	2
5	2025_09_11_142952_create_user_positions_table	2
6	2025_09_12_151147_create_tasks_table	3
\.


--
-- TOC entry 2221 (class 0 OID 0)
-- Dependencies: 181
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 6, true);


--
-- TOC entry 2197 (class 0 OID 44597)
-- Dependencies: 184
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.password_reset_tokens (username, token, created_at) FROM stdin;
\.


--
-- TOC entry 2206 (class 0 OID 44666)
-- Dependencies: 193
-- Data for Name: positions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.positions (uuid, name, created_at, updated_at) FROM stdin;
9faca92a-2085-4843-a1ff-c993dbaad3aa	Admin	2025-09-11 14:38:37	2025-09-11 14:38:37
f02f9afa-dff0-4320-8456-c50e71d7b4f5	Staff	2025-09-11 14:38:37	2025-09-11 14:38:37
c925b6b2-5070-468a-a07b-62147f5a3569	Supervisor	2025-09-12 13:33:48	2025-09-12 13:33:48
b0b151ed-d9c8-46f6-a302-96ede277d100	Intern	2025-09-12 13:34:15	2025-09-12 13:34:15
dfdce797-9c32-4298-a6e0-a2d19169a953	Manager	2025-09-11 14:38:37	2025-09-12 13:48:22
50fe5350-bffc-4914-aebc-0870f8480c80	Junior Staf	2025-09-13 09:26:01	2025-09-13 09:26:08
\.


--
-- TOC entry 2198 (class 0 OID 44605)
-- Dependencies: 185
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
wC0IbsCshLyZwrYk2zEONMAcYPceZy5xAFqUSdoB	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36	YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQVZLWUdCVFJud0tJbFR4RWdiS1Z2ckpoMFh3b3pwUXNxdDduTUlkWSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyNjoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL3Rhc2siO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czoyNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2xvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==	1757747892
SceMgK9BigdQXL5XRVPiZrWqLJjJmdkTNpPjMgP7	8a6476ee-124b-4611-8bb8-67e2e468a381	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36	YTo0OntzOjY6Il90b2tlbiI7czo0MDoid0ZMTkFIbGVrQXJoNGE3bHljTnZ5ZGVIZVlFUWFrVjk1NzRHN3VRaSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC90YXNrIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO3M6MzY6IjhhNjQ3NmVlLTEyNGItNDYxMS04YmI4LTY3ZTJlNDY4YTM4MSI7fQ==	1757755754
\.


--
-- TOC entry 2208 (class 0 OID 44696)
-- Dependencies: 195
-- Data for Name: tasks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tasks (uuid, user_id, todo, start_date, end_date, created_at, updated_at) FROM stdin;
45bf4e0d-2adc-41fc-bb58-0443d1b8559e	1488d8df-bd74-4db7-879e-6664b4e0104f	TESSS	2025-09-13 00:00:00	\N	2025-09-13 08:08:20	2025-09-13 08:08:20
4a4d2f89-b9da-455e-ba0a-4dc2cca4a783	1488d8df-bd74-4db7-879e-6664b4e0104f	YKSJGKDFSGDF	2025-09-13 00:00:00	\N	2025-09-13 08:14:47	2025-09-13 08:14:47
73c75d5d-df30-4381-beaf-65113ab2b54b	1488d8df-bd74-4db7-879e-6664b4e0104f	sdsfsdf	2025-09-13 00:00:00	2025-09-13 08:58:12	2025-09-13 08:57:50	2025-09-13 08:58:12
b1ed08b2-a221-4b6a-8512-02b28cfaf360	8a6476ee-124b-4611-8bb8-67e2e468a381	sdsdsd	2025-09-13 00:00:00	2025-09-13 09:26:32	2025-09-13 09:26:28	2025-09-13 09:26:32
\.


--
-- TOC entry 2207 (class 0 OID 44673)
-- Dependencies: 194
-- Data for Name: user_positions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_positions (uuid, user_id, position_id, created_at, updated_at) FROM stdin;
5cd772f7-ff27-40ef-afc6-465e1fb96ac9	1488d8df-bd74-4db7-879e-6664b4e0104f	dfdce797-9c32-4298-a6e0-a2d19169a953	2025-09-12 14:20:03	2025-09-12 14:20:03
3dd53989-c413-47cd-a07a-28cd2e2ca803	8a6476ee-124b-4611-8bb8-67e2e468a381	dfdce797-9c32-4298-a6e0-a2d19169a953	2025-09-13 09:23:23	2025-09-13 09:23:23
\.


--
-- TOC entry 2196 (class 0 OID 44587)
-- Dependencies: 183
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (uuid, name, username, password, remember_token, created_at, updated_at) FROM stdin;
1488d8df-bd74-4db7-879e-6664b4e0104f	Priti Fahira Yunita	pritifahira	$2y$12$MrjSYv53Kb6jsK.5jCfC7OXNnNAYRbYBVXzmslHr/Xx35r9nVidgy	\N	2025-09-11 15:15:40	2025-09-11 15:15:40
8a6476ee-124b-4611-8bb8-67e2e468a381	Ageng Susila Aw	ageng	$2y$12$z5YoRFG8x7FX4goxTOhikOwdT2fxHbSu0x0hfI5WuS4nEBTJcpVf2	\N	2025-09-13 09:16:14	2025-09-13 09:23:23
\.


--
-- TOC entry 2057 (class 2606 OID 44630)
-- Name: cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 2055 (class 2606 OID 44622)
-- Name: cache_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 2064 (class 2606 OID 44662)
-- Name: failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 2066 (class 2606 OID 44664)
-- Name: failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- TOC entry 2062 (class 2606 OID 44650)
-- Name: job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- TOC entry 2059 (class 2606 OID 44641)
-- Name: jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 2043 (class 2606 OID 44586)
-- Name: migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 2049 (class 2606 OID 44604)
-- Name: password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (username);


--
-- TOC entry 2068 (class 2606 OID 44672)
-- Name: positions_name_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.positions
    ADD CONSTRAINT positions_name_unique UNIQUE (name);


--
-- TOC entry 2070 (class 2606 OID 44670)
-- Name: positions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.positions
    ADD CONSTRAINT positions_pkey PRIMARY KEY (uuid);


--
-- TOC entry 2052 (class 2606 OID 44612)
-- Name: sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 2076 (class 2606 OID 44708)
-- Name: tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_pkey PRIMARY KEY (uuid);


--
-- TOC entry 2072 (class 2606 OID 44689)
-- Name: user_positions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_positions
    ADD CONSTRAINT user_positions_pkey PRIMARY KEY (uuid);


--
-- TOC entry 2074 (class 2606 OID 44687)
-- Name: user_positions_user_id_position_id_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_positions
    ADD CONSTRAINT user_positions_user_id_position_id_unique UNIQUE (user_id, position_id);


--
-- TOC entry 2045 (class 2606 OID 44594)
-- Name: users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (uuid);


--
-- TOC entry 2047 (class 2606 OID 44596)
-- Name: users_username_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_unique UNIQUE (username);


--
-- TOC entry 2060 (class 1259 OID 44642)
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- TOC entry 2050 (class 1259 OID 44614)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 2053 (class 1259 OID 44613)
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- TOC entry 2079 (class 2606 OID 44702)
-- Name: tasks_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(uuid) ON DELETE CASCADE;


--
-- TOC entry 2078 (class 2606 OID 44681)
-- Name: user_positions_position_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_positions
    ADD CONSTRAINT user_positions_position_id_foreign FOREIGN KEY (position_id) REFERENCES public.positions(uuid) ON DELETE CASCADE;


--
-- TOC entry 2077 (class 2606 OID 44676)
-- Name: user_positions_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_positions
    ADD CONSTRAINT user_positions_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(uuid) ON DELETE CASCADE;


--
-- TOC entry 2215 (class 0 OID 0)
-- Dependencies: 6
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA public FROM postgres;
GRANT ALL ON SCHEMA public TO postgres;
GRANT ALL ON SCHEMA public TO PUBLIC;


-- Completed on 2025-09-13 16:37:23

--
-- PostgreSQL database dump complete
--

