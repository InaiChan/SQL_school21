COMMENT ON TABLE person_discounts IS 'Таблица для храения информации о скидках пользователей и пиццерий';
COMMENT ON COLUMN person_discounts.id IS 'Первичный ключ';
COMMENT ON COLUMN person_discounts.person_id IS 'Уникальный идентификатор пользователя';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Уникальный идентификатор пиццерии';
COMMENT ON COLUMN person_discounts.discount IS 'Персональная скидка пользователя';