-- Case 24: Customer Support Management System
-- 03_aggregation.sql: Агрегаттық функциялар, GROUP BY және HAVING

-- 1. Өтінімдердің мәртебесі (status) бойынша саны
SELECT
    status,
    COUNT(*) AS ticket_count
FROM public.tickets
GROUP BY status
ORDER BY ticket_count DESC;

-- 2. Арна (channel) бойынша өтінім саны және орташа жауап уақыты (минутпен)
SELECT
    channel,
    COUNT(*) AS total_tickets,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (first_responded_at - created_at)) / 60.0)::NUMERIC,
        1
    ) AS avg_first_response_mins
FROM public.tickets
WHERE first_responded_at IS NOT NULL
GROUP BY channel
ORDER BY total_tickets DESC;

-- 3. Орташа бағалауы 4.0-ден жоғары өтінімдер/клиенттер (HAVING мысалы)
SELECT
    customer_id,
    COUNT(*) AS feedback_count,
    ROUND(AVG(rating)::NUMERIC, 2) AS avg_rating
FROM public.feedback
GROUP BY customer_id
HAVING AVG(rating) >= 4.0
ORDER BY avg_rating DESC;

-- 4. Кестелердегі жалпы жазба санын салыстыру
SELECT 'tickets' AS table_name, COUNT(*) AS row_count FROM public.tickets
UNION ALL
SELECT 'customers', COUNT(*) FROM public.customers
UNION ALL
SELECT 'agents', COUNT(*) FROM public.agents
UNION ALL
SELECT 'feedback', COUNT(*) FROM public.feedback;