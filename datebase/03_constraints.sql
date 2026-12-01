-- Case 24: Customer Support Management System
-- 03_constraints.sql: Тексеру шарттары (CHECK), бірегейлік және индекстер (PostgreSQL)

-- 1. Бағалау (rating) 1 мен 5 аралығында болуы керек
ALTER TABLE public.feedback
    DROP CONSTRAINT IF EXISTS chk_feedback_rating_range;

ALTER TABLE public.feedback
    ADD CONSTRAINT chk_feedback_rating_range CHECK (rating BETWEEN 1 AND 5);

-- 2. Басымдық салмағы (weight) оң сан болуы керек
ALTER TABLE public.priorities
    DROP CONSTRAINT IF EXISTS chk_priorities_weight_positive;

ALTER TABLE public.priorities
    ADD CONSTRAINT chk_priorities_weight_positive CHECK (weight > 0);

-- 3. SLA уақыт нысаналары оң сан болуы керек
ALTER TABLE public.service_level_agreements
    DROP CONSTRAINT IF EXISTS chk_sla_targets_positive;

ALTER TABLE public.service_level_agreements
    ADD CONSTRAINT chk_sla_targets_positive
    CHECK (first_response_target_mins > 0 AND resolution_target_mins > 0);

-- 4. Өтінім статустарының рұқсат етілген мәндері
ALTER TABLE public.tickets
    DROP CONSTRAINT IF EXISTS chk_tickets_status_valid;

ALTER TABLE public.tickets
    ADD CONSTRAINT chk_tickets_status_valid
    CHECK (status IN ('Open', 'In Progress', 'Resolved', 'Closed'));

-- 5. Жұмыс күні (day_of_week) 1-ден 7-ге дейін болуы керек
ALTER TABLE public.working_hours
    DROP CONSTRAINT IF EXISTS chk_working_hours_day_range;

ALTER TABLE public.working_hours
    ADD CONSTRAINT chk_working_hours_day_range CHECK (day_of_week BETWEEN 1 AND 7);

-- 6. Жиі сұралатын бағандарға индекстер
CREATE INDEX IF NOT EXISTS idx_tickets_status ON public.tickets(status);
CREATE INDEX IF NOT EXISTS idx_tickets_customer_id ON public.tickets(customer_id);
CREATE INDEX IF NOT EXISTS idx_tickets_company_id ON public.tickets(company_id);
CREATE INDEX IF NOT EXISTS idx_tickets_created_at ON public.tickets(created_at);
CREATE INDEX IF NOT EXISTS idx_ticket_assignments_ticket_id ON public.ticket_assignments(ticket_id);
CREATE INDEX IF NOT EXISTS idx_ticket_messages_ticket_id ON public.ticket_messages(ticket_id);
CREATE INDEX IF NOT EXISTS idx_feedback_ticket_id ON public.feedback(ticket_id);