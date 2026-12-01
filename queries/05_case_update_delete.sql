-- Case 24: Customer Support Management System
-- 05_case_update_delete.sql: CASE өрнегі, деректерді жаңарту (UPDATE) және жою (DELETE)

-- 1. Өтінім статусы мен басымдығын түсінікті атауға аудару (CASE)
SELECT
    ticket_number,
    subject,
    CASE status
        WHEN 'Open' THEN 'Жаңа / Ашық'
        WHEN 'In Progress' THEN 'Жұмыста'
        WHEN 'Resolved' THEN 'Шешілді'
        WHEN 'Closed' THEN 'Жабылды'
        ELSE status
    END AS status_kz,
    CASE
        WHEN first_responded_at IS NULL THEN 'Жауап күтуде'
        ELSE 'Жауап берілді'
    END AS response_state
FROM public.tickets
ORDER BY ticket_id;

-- 2. Мысал UPDATE (транзакция ішінде тек тексеру үшін көрсетілген)
BEGIN;

UPDATE public.tickets
SET status = 'In Progress'
WHERE ticket_number = 'TCK-2026-004' AND status = 'Open';

-- Тексеру:
SELECT ticket_number, status FROM public.tickets WHERE ticket_number = 'TCK-2026-004';

ROLLBACK; -- Тест өзгерісін қайтару; нақты сақтау үшін COMMIT қолданыңыз

-- 3. Мысал DELETE (артық тест жазбасын тек нақты шартымен жою)
BEGIN;

DELETE FROM public.feedback
WHERE feedback_id = 999999; -- Тек нақты қажетті ID немесе шарт көрсетіледі

ROLLBACK;