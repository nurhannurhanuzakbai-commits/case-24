-- Case 24: Customer Support Management System
-- 01_create_tables.sql: 15 кестені құру (PostgreSQL)

-- 1. Компаниялар
CREATE TABLE IF NOT EXISTS public.companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    industry VARCHAR(100),
    country VARCHAR(80),
    tier VARCHAR(20),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 2. Клиенттер
CREATE TABLE IF NOT EXISTS public.customers (
    customer_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES public.companies(company_id),
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(30),
    is_vip BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 3. Бөлімдер
CREATE TABLE IF NOT EXISTS public.departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 4. Жұмыс уақыты
CREATE TABLE IF NOT EXISTS public.working_hours (
    working_hours_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES public.departments(department_id),
    day_of_week SMALLINT NOT NULL,
    start_time TIME WITHOUT TIME ZONE NOT NULL,
    end_time TIME WITHOUT TIME ZONE NOT NULL,
    timezone VARCHAR(50)
);

-- 5. Операторлар / Агенттер
CREATE TABLE IF NOT EXISTS public.agents (
    agent_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES public.departments(department_id),
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL,
    role_level VARCHAR(30),
    is_active BOOLEAN DEFAULT TRUE,
    hired_at DATE
);

-- 6. Өтінім санаттары
CREATE TABLE IF NOT EXISTS public.ticket_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

-- 7. Басымдықтар
CREATE TABLE IF NOT EXISTS public.priorities (
    priority_id SERIAL PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    weight SMALLINT NOT NULL
);

-- 8. Қызмет көрсету деңгейі туралы келісімдер (SLA)
CREATE TABLE IF NOT EXISTS public.service_level_agreements (
    sla_id SERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    priority_id INTEGER REFERENCES public.priorities(priority_id),
    company_tier VARCHAR(20),
    first_response_target_mins INTEGER NOT NULL,
    resolution_target_mins INTEGER NOT NULL
);

-- 9. Өтінімдер (Tickets)
CREATE TABLE IF NOT EXISTS public.tickets (
    ticket_id SERIAL PRIMARY KEY,
    ticket_number VARCHAR(30) NOT NULL UNIQUE,
    customer_id INTEGER REFERENCES public.customers(customer_id),
    company_id INTEGER REFERENCES public.companies(company_id),
    category_id INTEGER REFERENCES public.ticket_categories(category_id),
    priority_id INTEGER REFERENCES public.priorities(priority_id),
    sla_id INTEGER REFERENCES public.service_level_agreements(sla_id),
    subject VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(25) NOT NULL,
    channel VARCHAR(25),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    first_responded_at TIMESTAMP WITHOUT TIME ZONE,
    resolved_at TIMESTAMP WITHOUT TIME ZONE,
    closed_at TIMESTAMP WITHOUT TIME ZONE
);

-- 10. Өтінімді агентке бекіту тарихы
CREATE TABLE IF NOT EXISTS public.ticket_assignments (
    assignment_id SERIAL PRIMARY KEY,
    ticket_id INTEGER REFERENCES public.tickets(ticket_id),
    agent_id INTEGER REFERENCES public.agents(agent_id),
    assigned_by_agent_id INTEGER REFERENCES public.agents(agent_id),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    unassigned_at TIMESTAMP WITHOUT TIME ZONE,
    is_current BOOLEAN DEFAULT TRUE
);

-- 11. Өтінім хат алмасулары / хабарламалар
CREATE TABLE IF NOT EXISTS public.ticket_messages (
    message_id SERIAL PRIMARY KEY,
    ticket_id INTEGER REFERENCES public.tickets(ticket_id),
    sender_type VARCHAR(20) NOT NULL,
    sender_id INTEGER,
    body TEXT NOT NULL,
    is_internal_note BOOLEAN DEFAULT FALSE,
    sent_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 12. Өтінім статусының өзгеру тарихы
CREATE TABLE IF NOT EXISTS public.ticket_status_history (
    history_id SERIAL PRIMARY KEY,
    ticket_id INTEGER REFERENCES public.tickets(ticket_id),
    old_status VARCHAR(25),
    new_status VARCHAR(25) NOT NULL,
    changed_by_agent_id INTEGER REFERENCES public.agents(agent_id),
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    note VARCHAR(255)
);

-- 13. Шешімдер (Resolutions)
CREATE TABLE IF NOT EXISTS public.ticket_resolutions (
    resolution_id SERIAL PRIMARY KEY,
    ticket_id INTEGER REFERENCES public.tickets(ticket_id),
    root_cause VARCHAR(150),
    resolution_summary TEXT,
    resolved_at TIMESTAMP WITHOUT TIME ZONE,
    resolved_by_agent_id INTEGER REFERENCES public.agents(agent_id)
);

-- 14. Эскалация тарихы
CREATE TABLE IF NOT EXISTS public.escalation_history (
    escalation_id SERIAL PRIMARY KEY,
    ticket_id INTEGER REFERENCES public.tickets(ticket_id),
    from_agent_id INTEGER REFERENCES public.agents(agent_id),
    to_agent_id INTEGER REFERENCES public.agents(agent_id),
    from_department_id INTEGER REFERENCES public.departments(department_id),
    to_department_id INTEGER REFERENCES public.departments(department_id),
    reason VARCHAR(255),
    escalated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 15. Кері байланыс / Бағалау
CREATE TABLE IF NOT EXISTS public.feedback (
    feedback_id SERIAL PRIMARY KEY,
    ticket_id INTEGER REFERENCES public.tickets(ticket_id),
    customer_id INTEGER REFERENCES public.customers(customer_id),
    rating SMALLINT NOT NULL,
    comment TEXT,
    submitted_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);