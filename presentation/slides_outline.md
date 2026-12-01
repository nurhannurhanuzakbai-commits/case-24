# ПРЕЗЕНТАЦИЯ МАТЕРИАЛЫ (10 СЛАЙД)
## Case 24: Customer Support Management System

* **1-слайд — Титулдық бет:** Case 24: Customer Support Management System. PostgreSQL (pgAdmin 4) базасында реляциялық жобалау және SQL-аналитика.
* **2-слайд — Жобаның мақсаты мен міндеті:** Қолдау қызметінің тикеттерін басқару, FRT/шешу уақытын және SLA сақталуын өлшеу, басқару шешімдеріне арналған аналитика.
* **3-слайд — Деректер базасының сәулеті (15 кесте):** `companies`, `customers`, `departments`, `agents`, `working_hours`, `ticket_categories`, `priorities`, `service_level_agreements`, `tickets`, `ticket_assignments`, `ticket_messages`, `ticket_status_history`, `escalation_history`, `ticket_resolutions`, `feedback`.
* **4-слайд — ERD диаграммасы және байланыстар:** `1:N` және `1:1` байланыстар, кілттер (`PK`, `FK`, `UNIQUE`) және деректер тұтастығы (`docs/erd.png`).
* **5-слайд — Сүзу және таңдау (1-модуль):** `WHERE`, `IN`, `LIKE`, `BETWEEN`, `ORDER BY` арқылы белгілі бір кезең мен санаттардағы тикеттерді іріктеу.
* **6-слайд — Агрегаттау, `GROUP BY` және `HAVING`:** Жалпы тикет статистикасы, санаттар бойынша тикет саны және орташа FRT көрсеткіштері.
* **7-слайд — Көпкестелік `JOIN` және `CASE WHEN` (SLA):** Тикет, клиент, компания, басымдық және SLA нормативтерін біріктіру; `SLA Сақталды`, `SLA Бұзылды`, `FRT Breach Risk` мәртебелерін есептеу.
* **8-слайд — Деректерді басқару (`UPDATE`, `DELETE`, `ALTER`, `DROP`):** Тикет мәртебесін жаңарту, ескі жазбаларды өшіру, `satisfaction_sent` бағанын қосу және `feedback.comment` ұзындығын кеңейту.
* **9-слайд — Негізгі бизнес-ұсыныстар (ТОП-5):** SLA ескертулері, `Critical`/`API` тикеттерді жедел маршруттау, дайын жауап үлгілері, эскалация талдауы және CSAT бақылауы.
* **10-слайд — Қорытынды және жоба құрылымы:** Барлық SQL-модульдер, ERD, құжаттама (`README.md`, `project_brief.md`, `database_documentation.md`) және нәтижелер толық дайындалды.