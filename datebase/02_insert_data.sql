-- Case 24: Customer Support Management System
-- 02_insert_data.sql: Тест деректерін енгізу (PostgreSQL)

-- 1. Компаниялар
INSERT INTO public.companies (name, industry, country, tier) VALUES
('Kaspi Pay Partner', 'Fintech', 'Kazakhstan', 'Enterprise'),
('Steppe Logistics', 'Logistics', 'Kazakhstan', 'Business'),
('Alatau MedTech', 'Healthcare', 'Kazakhstan', 'Enterprise'),
('Nomad Retail Group', 'Retail', 'Kazakhstan', 'Standard');

-- 2. Клиенттер
INSERT INTO public.customers (company_id, full_name, email, phone, is_vip) VALUES
(1, 'Айдос Серіков', 'aidos.serikov@example.kz', '+77011112233', TRUE),
(2, 'Мадина Нұрланова', 'madina.n@example.kz', '+77022223344', FALSE),
(3, 'Ержан Төлеуов', 'erzhan.t@example.kz', '+77053334455', TRUE),
(4, 'Әсел Қалиева', 'asel.kalieva@example.kz', '+77774445566', FALSE);

-- 3. Бөлімдер
INSERT INTO public.departments (name, description) VALUES
('L1 Support', 'Алғашқы байланыс және қарапайым өтінімдер'),
('L2 Technical Support', 'Техникалық ақаулар мен интеграциялар'),
('Billing & SLA', 'Төлемдер, шот-фактуралар және SLA бақылау');

-- 4. Жұмыс уақыты
INSERT INTO public.working_hours (department_id, day_of_week, start_time, end_time, timezone) VALUES
(1, 1, '09:00:00', '18:00:00', 'Asia/Almaty'),
(1, 2, '09:00:00', '18:00:00', 'Asia/Almaty'),
(2, 1, '09:00:00', '20:00:00', 'Asia/Almaty'),
(3, 1, '09:00:00', '18:00:00', 'Asia/Almaty');

-- 5. Операторлар / Агенттер
INSERT INTO public.agents (department_id, full_name, email, role_level, is_active, hired_at) VALUES
(1, 'Данияр Омаров', 'daniyar.o@support.kz', 'Junior', TRUE, '2025-03-10'),
(1, 'Камила Сағындық', 'kamila.s@support.kz', 'Middle', TRUE, '2024-07-01'),
(2, 'Тимур Әлімханов', 'timur.a@support.kz', 'Senior', TRUE, '2023-11-15'),
(3, 'Аружан Мұқанова', 'aruzhan.m@support.kz', 'Middle', TRUE, '2024-09-20');

-- 6. Өтінім санаттары
INSERT INTO public.ticket_categories (name, description) VALUES
('Auth & Access', 'Аккаунтқа кіру, рөлдер және құпиясөз'),
('API & Integration', 'Webhook, API кілттері және дерек алмасу'),
('Billing', 'Шоттар, тарифтер және төлем мәртебесі'),
('Bug Report', 'Жүйедегі қателер мен ақаулар');

-- 7. Басымдықтар
INSERT INTO public.priorities (name, weight) VALUES
('Low', 1),
('Medium', 2),
('High', 3),
('Critical', 4);

-- 8. Қызмет көрсету деңгейі туралы келісімдер (SLA)
INSERT INTO public.service_level_agreements (name, priority_id, company_tier, first_response_target_mins, resolution_target_mins) VALUES
('Critical Enterprise SLA', 4, 'Enterprise', 15, 120),
('High Business SLA', 3, 'Business', 30, 240),
('Standard Support SLA', 2, 'Standard', 60, 480),
('Low Priority SLA', 1, 'Standard', 120, 1440);

-- 9. Өтінімдер (Tickets)
INSERT INTO public.tickets (
    ticket_number, customer_id, company_id, category_id, priority_id, sla_id,
    subject, description, status, channel,
    created_at, first_responded_at, resolved_at, closed_at
) VALUES
('TCK-2026-001', 1, 1, 2, 4, 1, 'API таймаут қатесі', 'Төлем растау кезінде 504 қатесі шығып тұр', 'Resolved', 'Portal', '2026-11-10 09:10:00', '2026-11-10 09:20:00', '2026-11-10 10:45:00', '2026-11-10 11:00:00'),
('TCK-2026-002', 2, 2, 3, 3, 2, 'Айлық шоттағы қате сома', 'Қараша айының есебінде артық жол көрсетілген', 'In Progress', 'Email', '2026-11-12 10:00:00', '2026-11-12 10:25:00', NULL, NULL),
('TCK-2026-003', 3, 3, 1, 4, 1, 'Админ аккаунты бұғатталды', '2FA коды қабылданбай жатыр', 'Closed', 'Phone', '2026-11-14 14:05:00', '2026-11-14 14:15:00', '2026-11-14 15:10:00', '2026-11-14 15:30:00'),
('TCK-2026-004', 4, 4, 4, 2, 3, 'Есепті CSV форматында жүктеу', 'Үлкен файл жүктегенде баяулап кетеді', 'Open', 'Chat', '2026-11-18 11:30:00', NULL, NULL, NULL);

-- 10. Өтінімді агентке бекіту тарихы
INSERT INTO public.ticket_assignments (ticket_id, agent_id, assigned_by_agent_id, assigned_at, unassigned_at, is_current) VALUES
(1, 3, 2, '2026-11-10 09:15:00', NULL, TRUE),
(2, 4, 2, '2026-11-12 10:15:00', NULL, TRUE),
(3, 2, 1, '2026-11-14 14:08:00', '2026-11-14 14:20:00', FALSE),
(3, 3, 2, '2026-11-14 14:20:00', NULL, TRUE),
(4, 1, 2, '2026-11-18 11:35:00', NULL, TRUE);

-- 11. Өтінім хат алмасулары / хабарламалар
INSERT INTO public.ticket_messages (ticket_id, sender_type, sender_id, body, is_internal_note, sent_at) VALUES
(1, 'customer', 1, '504 қатесі әр 10-шы сұраныста қайталанады.', FALSE, '2026-11-10 09:10:00'),
(1, 'agent', 3, 'Логтарды тексердік, шлюз таймаутын арттырдық.', FALSE, '2026-11-10 09:20:00'),
(1, 'agent', 3, 'Келесі релизде пул лимитін көтеру керек.', TRUE, '2026-11-10 09:25:00'),
(2, 'customer', 2, 'Шот-фактураны түзетіп жіберуді сұраймын.', FALSE, '2026-11-12 10:00:00');

-- 12. Өтінім статусының өзгеру тарихы
INSERT INTO public.ticket_status_history (ticket_id, old_status, new_status, changed_by_agent_id, changed_at, note) VALUES
(1, NULL, 'Open', 1, '2026-11-10 09:10:00', 'Жаңа өтінім тіркелді'),
(1, 'Open', 'Resolved', 3, '2026-11-10 10:45:00', 'Таймаут мәселесі шешілді'),
(2, NULL, 'Open', 2, '2026-11-12 10:00:00', 'Тіркелді'),
(2, 'Open', 'In Progress', 4, '2026-11-12 10:25:00', 'Есеп тексерілуде');

-- 13. Шешімдер (Resolutions)
INSERT INTO public.ticket_resolutions (ticket_id, root_cause, resolution_summary, resolved_at, resolved_by_agent_id) VALUES
(1, 'Gateway timeout limit', 'Таймаут шегі 5 секундтан 20 секундқа ұлғайтылды', '2026-11-10 10:45:00', 3),
(3, 'Expired TOTP clock drift', 'Уақыт синхрондауы түзетіліп, аккаунт қайта қосылды', '2026-11-14 15:10:00', 3);

-- 14. Эскалация тарихы
INSERT INTO public.escalation_history (ticket_id, from_agent_id, to_agent_id, from_department_id, to_department_id, reason, escalated_at) VALUES
(3, 2, 3, 1, 2, 'Серверлік 2FA модулін тексеру қажет болды', '2026-11-14 14:20:00');

-- 15. Кері байланыс / Бағалау
INSERT INTO public.feedback (ticket_id, customer_id, rating, comment, submitted_at) VALUES
(1, 1, 5, 'Өте жылдам әрі нақты көмектесті.', '2026-11-10 11:15:00'),
(3, 3, 5, 'Мәселе 1 сағатта толық шешілді.', '2026-11-14 15:40:00');