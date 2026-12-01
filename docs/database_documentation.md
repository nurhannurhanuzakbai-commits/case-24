# Деректер базасының құжаттамасы (Database Documentation) — Case 24

## 1. Жалпы сипаттама
`case24` реляциялық деректер базасы **Customer Support Management System** (Клиенттерді қолдау және тикеттерді басқару жүйесі) үшін жобаланған. Схема **15 кестеден** тұрады және өтініштердің түсуінен бастап, басымдық пен SLA (`Service Level Agreement`) белгілеу, операторларға тағайындау, эскалациялау, жауап беру/шешу және кері байланыс жинау үдерістерін толық қамтиды.

## 2. 15 кестенің сөздігі және міндеті

| № | Кесте атауы | Негізгі міндеті | Негізгі өрістер мен байланыстар |
| :--- | :--- | :--- | :--- |
| 1 | `companies` | Клиенттік компаниялардың деректерін сақтау | `company_id` (PK), `name`, `industry`, `country`, `created_at` |
| 2 | `customers` | Өтініш қалдыратын клиенттер тізімі | `customer_id` (PK), `company_id` (FK -> `companies`), `full_name`, `email`, `phone`, `created_at` |
| 3 | `departments` | Қолдау бөлімдері (1-ші, 2-ші деңгей, биллинг, техникалық қолдау) | `department_id` (PK), `name`, `description` |
| 4 | `agents` | Қолдау операторлары мен инженерлер | `agent_id` (PK), `department_id` (FK -> `departments`), `full_name`, `email`, `role_level`, `is_active` |
| 5 | `working_hours` | Бөлімдер немесе қызмет көрсетудің жұмыс кестесі | `working_hour_id` (PK), `department_id` (FK -> `departments`), `day_of_week`, `start_time`, `end_time`, `timezone` |
| 6 | `ticket_categories` | Тикеттердің тақырыптық санаттары (API, Billing, Auth, UI т.б.) | `category_id` (PK), `name`, `parent_category_id` (FK), `description` |
| 7 | `priorities` | Тикеттердің басымдық деңгейлері (`Low`, `Medium`, `High`, `Critical`) | `priority_id` (PK), `name`, `level_order`, `color_code` |
| 8 | `service_level_agreements` | SLA нормативтері (бірінші жауап және шешу уақытының лимиттері) | `sla_id` (PK), `name`, `priority_id` (FK -> `priorities`), `first_response_target_mins`, `resolution_target_mins` |
| 9 | `tickets` | Негізгі өтініштер (тикеттер) кестесі | `ticket_id` (PK), `ticket_number` (UNIQUE), `customer_id` (FK), `company_id` (FK), `category_id` (FK), `priority_id` (FK), `sla_id` (FK), `channel`, `status`, `subject`, `created_at`, `first_responded_at`, `resolved_at`, `closed_at` |
| 10 | `ticket_assignments` | Тикеттерді операторларға бекіту және ауыстыру тарихы | `assignment_id` (PK), `ticket_id` (FK -> `tickets`), `agent_id` (FK -> `agents`), `assigned_at`, `unassigned_at`, `is_current` |
| 11 | `ticket_messages` | Клиент пен оператор арасындағы хаттар және ішкі жазбалар | `message_id` (PK), `ticket_id` (FK -> `tickets`), `sender_type`, `sender_id`, `body`, `is_internal_note`, `sent_at` |
| 12 | `ticket_status_history` | Тикет мәртебесінің өзгеру журналы (`Open`, `In Progress`, `Escalated`, `Resolved`, `Closed`) | `history_id` (PK), `ticket_id` (FK -> `tickets`), `old_status`, `new_status`, `changed_by_agent_id` (FK), `changed_at` |
| 13 | `escalation_history` | Күрделі тикеттерді жоғары деңгейге немесе басқа бөлімге эскалациялау тарихы | `escalation_id` (PK), `ticket_id` (FK -> `tickets`), `from_department_id` (FK), `to_department_id` (FK), `escalated_by_agent_id` (FK), `reason`, `escalated_at` |
| 14 | `ticket_resolutions` | Тикет бойынша қабылданған түпкілікті шешімдер мен себептері | `resolution_id` (PK), `ticket_id` (FK -> `tickets` UNIQUE), `resolved_by_agent_id` (FK -> `agents`), `root_cause`, `resolution_summary`, `resolved_at` |
| 15 | `feedback` | Тикет жабылғаннан кейінгі клиент бағасы мен пікірі (CSAT) | `feedback_id` (PK), `ticket_id` (FK -> `tickets` UNIQUE), `customer_id` (FK -> `customers`), `rating`, `comment`, `submitted_at` |

## 3. Негізгі байланыстар мен аналитикалық көрсеткіштер
* **1-ден көпке (`1:N`) байланыстар:** `companies -> customers`, `companies -> tickets`, `customers -> tickets`, `departments -> agents`, `ticket_categories -> tickets`, `priorities -> service_level_agreements`, `tickets -> ticket_messages`, `tickets -> ticket_assignments`, `tickets -> ticket_status_history`, `tickets -> escalation_history`.
* **1-ден 1-ге (`1:1` / `UNIQUE`) байланыстар:** әрбір аяқталған тикетке бір шешім (`ticket_resolutions.ticket_id` UNIQUE) және әдетте бір кері байланыс (`feedback.ticket_id` UNIQUE).
* **Негізгі есептелетін метрикалар:**
  * **FRT (минутпен):** `EXTRACT(EPOCH FROM (first_responded_at - created_at)) / 60.0`
  * **Resolution Time (минутпен):** `EXTRACT(EPOCH FROM (resolved_at - created_at)) / 60.0`
  * **SLA сақталу мәртебесі:** нақты уақытты `service_level_agreements` кестесіндегі нормативтермен салыстыру (`CASE WHEN`).