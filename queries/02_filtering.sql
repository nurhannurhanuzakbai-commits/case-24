-- Case 24: Customer Support Management System
-- 02_filtering.sql: Шарттар арқылы сүзу сұраныстары

-- 1. Әлі шешілмеген (Open немесе In Progress) өтінімдер
SELECT
    ticket_number,
    subject,
    status,
    created_at
FROM public.tickets
WHERE status IN ('Open', 'In Progress')
ORDER BY created_at;

-- 2. VIP клиенттердің тізімі
SELECT
    customer_id,
    full_name,
    email,
    phone
FROM public.customers
WHERE is_vip = TRUE;

-- 3. Алғашқы жауап уақыты әлі тіркелмеген өтінімдер
SELECT
    ticket_number,
    subject,
    status,
    created_at
FROM public.tickets
WHERE first_responded_at IS NULL;

-- 4. Белгілі бір уақыт аралығында ашылған өтінімдер
SELECT
    ticket_number,
    subject,
    status,
    created_at
FROM public.tickets
WHERE created_at BETWEEN '2026-11-10 00:00:00' AND '2026-11-15 23:59:59'
ORDER BY created_at;

-- 5. Тақырыбында "API" сөзі кездесетін өтінімдер
SELECT
    ticket_number,
    subject,
    status
FROM public.tickets
WHERE subject ILIKE '%API%';