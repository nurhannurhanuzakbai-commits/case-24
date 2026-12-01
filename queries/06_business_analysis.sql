-- Case 24: Customer Support Management System
-- 06_business_analysis.sql: SLA сақталуы және қолдау сапасы бойынша бизнес-талдау

-- 1. SLA бойынша алғашқы жауап уақытының сақталуын тексеру
SELECT
    t.ticket_number,
    t.subject,
    comp.name AS company_name,
    sla.name AS sla_name,
    sla.first_response_target_mins AS target_mins,
    ROUND(
        EXTRACT(EPOCH FROM (t.first_responded_at - t.created_at)) / 60.0::NUMERIC,
        1
    ) AS actual_response_mins,
    CASE
        WHEN t.first_responded_at IS NULL THEN 'Жауап жоқ'
        WHEN EXTRACT(EPOCH FROM (t.first_responded_at - t.created_at)) / 60.0 <= sla.first_response_target_mins
            THEN 'SLA орындалды'
        ELSE 'SLA бұзылды'
    END AS sla_status
FROM public.tickets t
LEFT JOIN public.companies comp ON t.company_id = comp.company_id
LEFT JOIN public.service_level_agreements sla ON t.sla_id = sla.sla_id
ORDER BY t.ticket_id;

-- 2. Агенттер бойынша бекітілген өтінімдер және жабылған/шешілген өтінімдер саны
SELECT
    a.full_name AS agent_name,
    d.name AS department_name,
    COUNT(ta.assignment_id) AS assigned_tickets_count,
    COUNT(t.ticket_id) FILTER (WHERE t.status IN ('Resolved', 'Closed')) AS completed_tickets_count
FROM public.agents a
LEFT JOIN public.departments d ON a.department_id = d.department_id
LEFT JOIN public.ticket_assignments ta ON a.agent_id = ta.agent_id
LEFT JOIN public.tickets t ON ta.ticket_id = t.ticket_id
GROUP BY a.agent_id, a.full_name, d.name
ORDER BY completed_tickets_count DESC, a.full_name;

-- 3. Компаниялар бойынша өтінім саны және орташа бағалау (CSAT)
SELECT
    comp.name AS company_name,
    comp.tier,
    COUNT(DISTINCT t.ticket_id) AS total_tickets,
    ROUND(AVG(f.rating)::NUMERIC, 2) AS avg_csat_rating
FROM public.companies comp
LEFT JOIN public.tickets t ON comp.company_id = t.company_id
LEFT JOIN public.feedback f ON t.ticket_id = f.ticket_id
GROUP BY comp.company_id, comp.name, comp.tier
ORDER BY total_tickets DESC, comp.name;