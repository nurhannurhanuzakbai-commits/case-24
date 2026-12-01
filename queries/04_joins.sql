-- Case 24: Customer Support Management System
-- 04_joins.sql: Кестелерді біріктіру сұраныстары (JOIN)

-- 1. Өтінімдердің толық көрінісі: клиент, компания, санат және басымдық
SELECT
    t.ticket_number,
    t.subject,
    t.status,
    c.full_name AS customer_name,
    comp.name AS company_name,
    cat.name AS category_name,
    p.name AS priority_name
FROM public.tickets t
INNER JOIN public.customers c ON t.customer_id = c.customer_id
LEFT JOIN public.companies comp ON t.company_id = comp.company_id
LEFT JOIN public.ticket_categories cat ON t.category_id = cat.category_id
LEFT JOIN public.priorities p ON t.priority_id = p.priority_id
ORDER BY t.ticket_id;

-- 2. Қазіргі бекітілген операторлармен бірге өтінімдер тізімі
SELECT
    t.ticket_number,
    t.subject,
    t.status,
    a.full_name AS assigned_agent,
    d.name AS department_name
FROM public.tickets t
LEFT JOIN public.ticket_assignments ta
    ON t.ticket_id = ta.ticket_id AND ta.is_current = TRUE
LEFT JOIN public.agents a ON ta.agent_id = a.agent_id
LEFT JOIN public.departments d ON a.department_id = d.department_id
ORDER BY t.ticket_id;

-- 3. Өтінімдер мен кері байланыс (бағалау) деректері
SELECT
    t.ticket_number,
    t.subject,
    t.status,
    f.rating,
    f.comment
FROM public.tickets t
LEFT JOIN public.feedback f ON t.ticket_id = f.ticket_id
ORDER BY t.ticket_id;