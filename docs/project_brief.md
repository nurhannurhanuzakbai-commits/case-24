# Жоба сипаттамасы (Project Brief) — Case 24

## 1. Бизнес-сценарий және мақсаты
Кейс 24 бойынша жүйе клиенттерден келіп түсетін өтініштерді (тикеттерді) тіркеу, басымдық пен SLA (`Service Level Agreement`) талаптарына сәйкес бөлу, бөлімдер мен инженерлер арасында эскалациялау, хат алмасу мен шешімдерді сақтау және қолдау сапасын бағалау үдерістерін қамтиды.

Жобаның басты мақсаты — қолдау қызметінің тиімділігін бағалауға мүмкіндік беретін таза, тұтас реляциялық құрылым құру және келесі негізгі метрикаларды есептеу:
* **FRT (First Response Time):** өтініш тіркелген сәттен алғашқы жауап берілгенге дейінгі уақыт;
* **Resolution Time:** өтініштің толық шешілу уақыты;
* **SLA Compliance:** бірінші жауап және шешу уақыты бойынша SLA нормаларының сақталуы немесе бұзылуы;
* **Workload & Quality:** санаттар, арналар, бөлімдер және операторлар бойынша тикеттер саны мен клиенттердің бағалауы (`feedback`).

## 2. Негізгі жетістіктер (орындалған кезеңдер)
* `case24` базасында 15 кесте құрылды (`agents`, `companies`, `customers`, `departments`, `escalation_history`, `feedback`, `priorities`, `service_level_agreements`, `ticket_assignments`, `ticket_categories`, `ticket_messages`, `ticket_resolutions`, `ticket_status_history`, `tickets`, `working_hours`)[cite: 1, 2, 3].
* Тест деректері жүктеліп, `SELECT COUNT(*)` арқылы тексерілді[cite: 2, 3].
* `WHERE`, `IN`, `LIKE`, `BETWEEN`, агрегаттық функциялар, `GROUP BY` / `HAVING`, көпкестелік `JOIN`, `CASE WHEN` және `UPDATE` / `DELETE` / `ALTER TABLE` / `DROP TABLE` сұраныстары орындалды[cite: 4, 5, 6, 7].
* ERD схемасы (`sql.pgerd`) жасалды[cite: 4, 5, 6, 7].

## 3. Келесі қадамдар
* `sql.pgerd` схемасын `docs/erd.png` ретінде сақтау[cite: 4, 5, 6, 7].
* `docs/database_documentation.md` (15 кестенің толық сипаттамасы) дайындау.
* Қорытынды есеп (`final_report.pdf`) мен қорғау презентациясын (`final_presentation.pdf`) рәсімдеу.