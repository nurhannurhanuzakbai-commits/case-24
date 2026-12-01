-- Case 24: Customer Support Management System
-- 01_basic_queries.sql: Негізгі таңдау (SELECT) және сұрыптау (ORDER BY) сұраныстары

-- 1. Барлық өтінімдерді жаңасынан бастап шығару
SELECT
    ticket_id,
    ticket_number,
    subject,
    status,
    channel,
    created_at
FROM public.tickets
ORDER BY created_at DESC;

-- 2. Белсенді операторлар тізімі
SELECT
    agent_id,
    full_name,
    role_level,
    hired_at
FROM public.agents
WHERE is_active = TRUE
ORDER BY full_name ASC;

-- 3. Компаниялар тізімі және деңгейлері (tier)
SELECT
    company_id,
    name AS company_name,
    industry,
    country,
    tier
FROM public.companies
ORDER BY company_id;

-- 4. Басымдықтарды салмағы бойынша кему ретімен көрсету
SELECT
    priority_id,
    name AS priority_name,
    weight
FROM public.priorities
ORDER BY weight DESC;