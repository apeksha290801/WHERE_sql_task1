--
-- PostgreSQL database dump
--

\restrict ZY78Ur1jg34hfzxRZxgEMnShum08NY24HUw4T6eoJyiWJnb42CeaQ6LaQKL68Rf

-- Dumped from database version 17.9
-- Dumped by pg_dump version 17.9

-- Started on 2026-04-14 14:09:05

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
-- TOC entry 219 (class 1259 OID 16409)
-- Name: employees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employees (
    emp_id integer NOT NULL,
    name character varying(50) NOT NULL,
    gender character varying(10),
    age integer,
    department character varying(50),
    salary numeric(10,2),
    join_date date,
    CONSTRAINT employees_age_check CHECK ((age > 18))
);


ALTER TABLE public.employees OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16396)
-- Name: studentname; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.studentname (
    did1 integer NOT NULL,
    studentname character varying,
    ispass boolean,
    cgp double precision
);


ALTER TABLE public.studentname OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16389)
-- Name: userdata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.userdata (
    userid bigint NOT NULL,
    username character varying
);


ALTER TABLE public.userdata OWNER TO postgres;

--
-- TOC entry 4903 (class 0 OID 16409)
-- Dependencies: 219
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employees (emp_id, name, gender, age, department, salary, join_date) FROM stdin;
1	Amit Sharma	Male	25	IT	45000.00	2022-01-15
2	Priya Singh	Female	28	HR	40000.00	2021-03-10
3	Rahul Verma	Male	30	Finance	55000.00	2020-07-22
4	Sneha Patil	Female	26	IT	\N	2023-02-18
5	Karan Mehta	Male	32	Marketing	60000.00	\N
6	Neha Joshi	Female	\N	HR	42000.00	2022-06-25
7	Rohit Gupta	Male	29	\N	52000.00	2021-09-30
8	Pooja Desai	Female	31	Finance	\N	2020-12-12
9	Vikas Yadav	Male	35	Operations	62000.00	2018-08-19
10	Anjali Kulkarni	Female	24	Marketing	39000.00	\N
11	Suresh Nair	Male	\N	Operations	61000.00	2019-05-14
12	Meena Iyer	Female	29	IT	53000.00	2021-10-20
\.


--
-- TOC entry 4902 (class 0 OID 16396)
-- Dependencies: 218
-- Data for Name: studentname; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.studentname (did1, studentname, ispass, cgp) FROM stdin;
\.


--
-- TOC entry 4901 (class 0 OID 16389)
-- Dependencies: 217
-- Data for Name: userdata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.userdata (userid, username) FROM stdin;
1	user1
\.


--
-- TOC entry 4755 (class 2606 OID 16414)
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (emp_id);


--
-- TOC entry 4753 (class 2606 OID 16402)
-- Name: studentname studentname_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.studentname
    ADD CONSTRAINT studentname_pkey PRIMARY KEY (did1);


--
-- TOC entry 4751 (class 2606 OID 16395)
-- Name: userdata userdata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.userdata
    ADD CONSTRAINT userdata_pkey PRIMARY KEY (userid);


-- Completed on 2026-04-14 14:09:06

--
-- PostgreSQL database dump complete
--

\unrestrict ZY78Ur1jg34hfzxRZxgEMnShum08NY24HUw4T6eoJyiWJnb42CeaQ6LaQKL68Rf

