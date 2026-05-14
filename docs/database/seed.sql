-- =====================================================
-- НАПОЛНЕНИЕ ТАБЛИЦ ТЕСТОВЫМИ ДАННЫМИ
-- =====================================================

-- 1. СТРАНЫ
INSERT INTO strana (id, nazvanie_strany) VALUES
    (1, 'Россия'),
    (2, 'Беларусь'),
    (3, 'Казахстан'),
    (4, 'Германия'),
    (5, 'Франция')
ON CONFLICT (id) DO NOTHING;

-- 2. РЕГИОНЫ
INSERT INTO region (id, strana_id, nazvanie_regiona) VALUES
    (1, 1, 'Москва и Московская область'),
    (2, 1, 'Санкт-Петербург и Ленинградская область'),
    (3, 1, 'Республика Татарстан'),
    (4, 1, 'Краснодарский край'),
    (5, 2, 'Минская область'),
    (6, 2, 'Гомельская область'),
    (7, 3, 'Алматинская область'),
    (8, 4, 'Бавария'),
    (9, 4, 'Берлин'),
    (10, 5, 'Иль-де-Франс')
ON CONFLICT (id) DO NOTHING;

-- 3. ГОРОДА
INSERT INTO gorod (id, region_id, nazvanie_goroda) VALUES
    (1, 1, 'Москва'),
    (2, 1, 'Мытищи'),
    (3, 2, 'Санкт-Петербург'),
    (4, 3, 'Казань'),
    (5, 4, 'Сочи'),
    (6, 5, 'Минск'),
    (7, 6, 'Гомель'),
    (8, 7, 'Алматы'),
    (9, 8, 'Мюнхен'),
    (10, 9, 'Берлин')
ON CONFLICT (id) DO NOTHING;

-- 4. gorodstrana
INSERT INTO gorodstrana (gorod_id, strana_id) VALUES
    (1, 1), (2, 1), (3, 1), (4, 1), (5, 1),
    (6, 2), (7, 2), (8, 3), (9, 4), (10, 4)
ON CONFLICT (gorod_id, strana_id) DO NOTHING;

-- 5. tip_roli
INSERT INTO tip_roli (id, nazvanie_roli, opisanie) VALUES
    (1, 'Администратор', 'Полный доступ ко всем функциям системы'),
    (2, 'Модератор', 'Проверка объявлений и отзывов, решение споров'),
    (3, 'Арендодатель', 'Размещение объявлений о сдаче жилья'),
    (4, 'Арендатор', 'Поиск и бронирование жилья')
ON CONFLICT (id) DO NOTHING;

-- 6. object_bd
INSERT INTO object_bd (id, nazvanie_tablitsy, nazvanie_atributa) VALUES
    (1, 'polzovatel', 'all'),
    (2, 'kartochka_kvartiry', 'all'),
    (3, 'kartochka_kvartiry', 'tsena'),
    (4, 'bronirovaniye', 'all'),
    (5, 'otzivy', 'all'),
    (6, 'zaprosi_podderzhki', 'all'),
    (7, 'polzovatel', 'login'),
    (8, 'polzovatel', 'email'),
    (9, 'kartochka_kvartiry', 'adres_kvartiry'),
    (10, 'kartochka_kvartiry', 'opisaniye_kvartiry')
ON CONFLICT (id) DO NOTHING;

-- 7. roli_obekty
INSERT INTO roli_obekty (tip_roli_id, object_bd_id) VALUES
    (1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6),
    (2, 2), (2, 5),
    (3, 2), (3, 3),
    (4, 4)
ON CONFLICT (tip_roli_id, object_bd_id) DO NOTHING;

-- 8. ПОЛЬЗОВАТЕЛИ (БЕЗ photo)
INSERT INTO polzovatel (id, login, parol, email, telefon, imya, familiya, data_rozhdeniya, created_at) VALUES
    (1, 'admin', '$2a$11$K8QqP3Z7Z7Z7Z7Z7Z7Z7ZuL8QqP3Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z', 'admin@mail.ru', '+70001112233', 'Иван', 'Иванов', '1985-05-15', '2024-01-01 10:00:00'),
    (2, 'moder1', '$2a$11$K8QqP3Z7Z7Z7Z7Z7Z7Z7ZuL8QqP3Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z', 'moder1@mail.ru', '+70001112234', 'Петр', 'Петров', '1990-03-20', '2024-01-02 10:00:00'),
    (3, 'owner1', '$2a$11$K8QqP3Z7Z7Z7Z7Z7Z7Z7ZuL8QqP3Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z', 'owner1@yandex.ru', '+70001112235', 'Сергей', 'Сергеев', '1982-11-10', '2024-01-03 10:00:00'),
    (4, 'owner2', '$2a$11$K8QqP3Z7Z7Z7Z7Z7Z7Z7ZuL8QqP3Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z', 'owner2@yandex.ru', '+70001112236', 'Анна', 'Антонова', '1988-07-25', '2024-01-04 10:00:00'),
    (5, 'tenant1', '$2a$11$K8QqP3Z7Z7Z7Z7Z7Z7Z7ZuL8QqP3Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z', 'tenant1@mail.ru', '+70001112237', 'Алексей', 'Алексеев', '1995-01-30', '2024-01-05 10:00:00'),
    (6, 'tenant2', '$2a$11$K8QqP3Z7Z7Z7Z7Z7Z7Z7ZuL8QqP3Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z', 'tenant2@mail.ru', '+70001112238', 'Мария', 'Морозова', '1992-09-12', '2024-01-06 10:00:00'),
    (7, 'tenant3', '$2a$11$K8QqP3Z7Z7Z7Z7Z7Z7Z7ZuL8QqP3Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z', 'tenant3@gmail.com', '+70001112239', 'Дмитрий', 'Дмитриев', '1998-04-18', '2024-01-07 10:00:00'),
    (8, 'owner3', '$2a$11$K8QqP3Z7Z7Z7Z7Z7Z7Z7ZuL8QqP3Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z', 'owner3@mail.ru', '+70001112240', 'Ольга', 'Орлова', '1985-12-05', '2024-01-08 10:00:00'),
    (9, 'moder2', '$2a$11$K8QqP3Z7Z7Z7Z7Z7Z7Z7ZuL8QqP3Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z', 'moder2@platforma.ru', '+70001112241', 'Наталья', 'Наумова', '1991-06-22', '2024-01-09 10:00:00'),
    (10, 'tenant4', '$2a$11$K8QqP3Z7Z7Z7Z7Z7Z7Z7ZuL8QqP3Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z7Z', 'tenant4@yandex.ru', '+70001112242', 'Павел', 'Павлов', '1996-02-14', '2024-01-10 10:00:00')
ON CONFLICT (id) DO NOTHING;

-- 9. rol_polzovatelya
INSERT INTO rol_polzovatelya (id, polzovatel_id, tip_roli_id, data_naznacheniya, data_snyatiya) VALUES
    (1, 1, 1, '2024-01-01 00:00:00', NULL),
    (2, 2, 2, '2024-01-02 00:00:00', NULL),
    (3, 3, 3, '2024-01-03 00:00:00', NULL),
    (4, 4, 3, '2024-01-04 00:00:00', NULL),
    (5, 5, 4, '2024-01-05 00:00:00', NULL),
    (6, 6, 4, '2024-01-06 00:00:00', NULL),
    (7, 7, 4, '2024-01-07 00:00:00', NULL),
    (8, 8, 3, '2024-01-08 00:00:00', NULL),
    (9, 9, 2, '2024-01-09 00:00:00', NULL),
    (10, 10, 4, '2024-01-10 00:00:00', NULL)
ON CONFLICT (id) DO NOTHING;

-- 10. administrator
INSERT INTO administrator (polzovatel_id, posledniy_vhod) VALUES
    (1, '2026-03-10 10:00:00')
ON CONFLICT (polzovatel_id) DO NOTHING;

-- 11. moderator
INSERT INTO moderator (polzovatel_id, data_naznacheniya, posledniy_vhod, kolichestvo_proverok) VALUES
    (2, '2024-01-02', '2026-03-09 15:00:00', 150),
    (9, '2024-01-09', '2026-03-08 12:00:00', 45)
ON CONFLICT (polzovatel_id) DO NOTHING;

-- 12. arendodatel
INSERT INTO arendodatel (polzovatel_id, otchestvo, kolichestvo_obyavleniy) VALUES
    (3, 'Иванович', 5),
    (4, 'Сергеевна', 3),
    (8, 'Петровна', 2)
ON CONFLICT (polzovatel_id) DO NOTHING;

-- 13. arendator
INSERT INTO arendator (polzovatel_id, otchestvo) VALUES
    (5, 'Алексеевич'),
    (6, 'Дмитриевна'),
    (7, 'Андреевич'),
    (10, 'Павлович')
ON CONFLICT (polzovatel_id) DO NOTHING;

-- 14. АВАТАРЫ ПОЛЬЗОВАТЕЛЕЙ (avatary_polzovatelya)
INSERT INTO avatary_polzovatelya (polzovatel_id, url_avatar, imya_faila, data_obnovleniya) VALUES
    (3, '/uploads/avatars/3/owner1_avatar.jpg', 'owner1_avatar.jpg', '2024-01-03 10:00:00'),
    (5, '/uploads/avatars/5/tenant1_avatar.jpg', 'tenant1_avatar.jpg', '2024-01-05 10:00:00'),
    (8, '/uploads/avatars/8/owner3_avatar.jpg', 'owner3_avatar.jpg', '2024-01-08 10:00:00')
ON CONFLICT (polzovatel_id) DO NOTHING;

-- 15. nalichiye_zhivotnykh
INSERT INTO nalichiye_zhivotnykh (id, nazvanie) VALUES
    (1, 'Кот'),
    (2, 'Собака'),
    (3, 'Другое животное'),
    (4, 'Нет животных')
ON CONFLICT (id) DO NOTHING;

-- 16. nalichiye_zhivotnykh_arendator
INSERT INTO nalichiye_zhivotnykh_arendator (nalichiye_zhivotnykh_id, arendator_polzovatel_id) VALUES
    (1, 5),
    (4, 6),
    (2, 7),
    (3, 10)
ON CONFLICT (nalichiye_zhivotnykh_id, arendator_polzovatel_id) DO NOTHING;

-- 17. nalichiye_detey
INSERT INTO nalichiye_detey (id, nalichiye, opisanie) VALUES
    (1, 'Нет детей', NULL),
    (2, 'Есть дети', 'Один ребёнок 4 года'),
    (3, 'Есть дети', 'Двое детей 6 и 9 лет'),
    (4, 'Есть дети', 'Дети 7–14 лет'),
    (5, 'Есть дети', 'Подростки старше 14 лет')
ON CONFLICT (id) DO NOTHING;

-- 18. arendator_nalichiye_detey
INSERT INTO arendator_nalichiye_detey (arendator_polzovatel_id, nalichiye_detey_id) VALUES
    (5, 2),
    (6, 1),
    (7, 3),
    (10, 4)
ON CONFLICT (arendator_polzovatel_id, nalichiye_detey_id) DO NOTHING;

-- 19. kartochka_kvartiry
INSERT INTO kartochka_kvartiry (
    id, arendodatel_id, gorod_id, opisaniye_kvartiry, adres_kvartiry,
    ploshad, tsena, komnat, etazh, etazhnost, remont,
    mebel, tehnika, internet, parkovka, lift, balkon,
    zhivotnye_dopustimo, deti_dopustimy, kuriye_dopustimo,
    min_srok_v_sutkah, zalog
) VALUES
    (1, 3, 1, 'Светлая двушка в центре Москвы, рядом с метро. Вся необходимая мебель и техника.', 'ул. Профсоюзная, 12', 52, 3800, 2, 6, 9, 'Евро', 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 5000),
    (2, 3, 1, 'Студия в новом ЖК с современным ремонтом. Развитая инфраструктура.', 'Новоданиловская наб., 6', 38, 4500, 1, 12, 16, 'Дизайнерский', 1, 1, 1, 1, 1, 0, 0, 1, 0, 2, 10000),
    (3, 4, 3, 'Трёшка у метро в Санкт-Петербурге. Просторная квартира.', 'Невский пр., 85', 68, 5200, 3, 4, 5, 'Косметический', 1, 1, 1, 0, 0, 1, 1, 1, 1, 3, 7000),
    (4, 4, 4, 'Двушка в центре Казани, пешая доступность до Кремля.', 'ул. Баумана, 15', 55, 3500, 2, 5, 10, 'Евро', 1, 1, 1, 1, 1, 1, 1, 0, 1, 30, 4000),
    (5, 8, 5, 'Апартаменты у моря в Сочи с видом на Чёрное море.', 'ул. Морская, 5', 45, 6000, 1, 7, 14, 'Современный', 1, 1, 1, 1, 0, 1, 1, 1, 0, 3, 8000),
    (6, 3, 3, 'Уютная однушка в спальном районе Санкт-Петербурга.', 'Московский пр., 22', 33, 3200, 1, 3, 5, 'Косметический', 0, 1, 0, 0, 1, 0, 1, 0, 1, 1, 3000),
    (7, 4, 4, 'Квартира с видом на Казанский Кремль. Высокий этаж.', 'ул. Кремлёвская, 10', 62, 4900, 2, 8, 12, 'Евро', 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 6000),
    (8, 8, 5, 'Дом в пригороде Сочи с собственным участком и парковкой.', 'п. Горный, 7', 80, 7500, 4, 2, 2, 'Частный дом', 1, 1, 1, 1, 0, 1, 1, 1, 1, 5, 12000),
    (9, 3, 6, 'Квартира в центре Минска на проспекте Независимости.', 'пр. Независимости, 30', 50, 4000, 2, 5, 9, 'Евро', 1, 1, 1, 0, 1, 1, 1, 1, 0, 2, 5000),
    (10, 4, 7, 'Уютная двушка в центре Гомеля, недалеко от парка.', 'ул. Советская, 12', 48, 2800, 2, 4, 5, 'Косметический', 0, 1, 0, 0, 1, 1, 1, 1, 1, 1, 4000)
ON CONFLICT (id) DO NOTHING;

-- 20. photo_kvartiry
INSERT INTO photo_kvartiry (id, kartochka_kvartiry_id, url_photo, poryadok) VALUES
    (1, 1, '/uploads/apartments/1/main.jpg', 0),
    (2, 1, '/uploads/apartments/1/kitchen.jpg', 1),
    (3, 1, '/uploads/apartments/1/bedroom.jpg', 2),
    (4, 2, '/uploads/apartments/2/main.jpg', 0),
    (5, 2, '/uploads/apartments/2/bathroom.jpg', 1),
    (6, 3, '/uploads/apartments/3/main.jpg', 0),
    (7, 3, '/uploads/apartments/3/kitchen.jpg', 1),
    (8, 3, '/uploads/apartments/3/living.jpg', 2),
    (9, 4, '/uploads/apartments/4/main.jpg', 0),
    (10, 5, '/uploads/apartments/5/main.jpg', 0),
    (11, 6, '/uploads/apartments/6/main.jpg', 0),
    (12, 7, '/uploads/apartments/7/main.jpg', 0),
    (13, 8, '/uploads/apartments/8/main.jpg', 0),
    (14, 9, '/uploads/apartments/9/main.jpg', 0),
    (15, 10, '/uploads/apartments/10/main.jpg', 0)
ON CONFLICT (id) DO NOTHING;

-- 21. СТАТУСЫ БРОНИРОВАНИЯ
INSERT INTO status_bronirovaniya (id, nazvanie) VALUES
    (1, 'Новая'),
    (2, 'Подтверждена'),
    (3, 'Отменена'),
    (4, 'Завершена')
ON CONFLICT (id) DO NOTHING;

-- 22. bronirovaniye
INSERT INTO bronirovaniye (id, arendator_polzovatel_id, kartochka_kvartiry_id, data_zayezda, data_vyyezda, status_id, created_at) VALUES
    (1, 5, 1, '2026-03-10', '2026-03-17', 4, '2026-02-01 10:00:00'),
    (2, 6, 2, '2026-04-05', '2026-04-12', 2, '2026-02-15 14:30:00'),
    (3, 7, 3, '2026-05-20', '2026-05-27', 4, '2026-03-01 09:00:00'),
    (4, 5, 4, '2026-06-01', '2026-06-08', 4, '2026-03-10 11:00:00'),
    (5, 10, 5, '2026-06-10', '2026-06-20', 4, '2026-03-15 16:00:00'),
    (6, 6, 6, '2026-07-01', '2026-07-07', 2, '2026-04-01 10:00:00'),
    (7, 7, 7, '2026-07-15', '2026-07-22', 4, '2026-04-10 12:00:00'),
    (8, 5, 8, '2026-08-01', '2026-08-10', 4, '2026-05-01 09:30:00'),
    (9, 10, 9, '2026-08-12', '2026-08-19', 4, '2026-05-15 14:00:00'),
    (10, 6, 10, '2026-09-01', '2026-09-08', 2, '2026-06-01 11:00:00')
ON CONFLICT (id) DO NOTHING;

-- 23. status_predoplaty
INSERT INTO status_predoplaty (id, nazvanie_statusa, opisanie) VALUES
    (1, 'Ожидает оплаты', 'Платёж ещё не поступил'),
    (2, 'Оплачен', 'Средства получены'),
    (3, 'Подтверждён', 'Оплата проверена'),
    (4, 'Возвращён', 'Средства возвращены арендатору'),
    (5, 'Отменён', 'Бронирование отменено до оплаты')
ON CONFLICT (id) DO NOTHING;

-- 24. sposob_oplaty
INSERT INTO sposob_oplaty (id, nazvanie) VALUES
    (1, 'Банковская карта'),
    (2, 'Банковский перевод'),
    (3, 'Наличные')
ON CONFLICT (id) DO NOTHING;

-- 25. predoplata
INSERT INTO predoplata (id, bronirovaniye_id, status_predoplaty_id, sposob_oplaty_id, summa, data_platezha, nomer_transaktsii) VALUES
    (1, 1, 3, 1, 3800, '2026-03-05 14:30:00', 'TX001'),
    (2, 2, 1, 2, 0, NULL, NULL),
    (3, 3, 3, 3, 5200, '2026-05-15 09:45:00', 'CASH001'),
    (4, 4, 2, 1, 3500, '2026-05-28 11:00:00', 'TX002'),
    (5, 5, 3, 1, 6000, '2026-06-01 12:00:00', 'TX003'),
    (6, 6, 1, 2, 0, NULL, NULL),
    (7, 7, 3, 3, 4900, '2026-07-10 10:00:00', 'CASH002'),
    (8, 8, 3, 1, 7500, '2026-07-25 15:30:00', 'TX004'),
    (9, 9, 2, 1, 4000, '2026-08-05 09:00:00', 'TX005'),
    (10, 10, 1, 2, 0, NULL, NULL)
ON CONFLICT (id) DO NOTHING;

-- 26. reyting_klassifikator
INSERT INTO reyting_klassifikator (id, otsenka, opisanie) VALUES
    (1, 1, 'Ужасно — не рекомендую'),
    (2, 2, 'Плохо — есть серьёзные недостатки'),
    (3, 3, 'Нормально — соответствует ожиданиям'),
    (4, 4, 'Хорошо — приятно удивлён'),
    (5, 5, 'Отлично — превзошло ожидания')
ON CONFLICT (id) DO NOTHING;

-- 27. otzivy
INSERT INTO otzivy (id, moderator_polzovatel_id, bronirovaniye_id, reyting_klassifikator_id, tekst_otzyva, date, odobreno) VALUES
    (1, 2, 1, 5, 'Отличная квартира, всё чисто, есть всё необходимое. Хозяин приветливый.', '2026-03-18 11:20:00', B'1'),
    (2, 2, 2, 4, 'Хорошая студия, удобное расположение. Немного шумновато из-за стройки рядом.', '2026-04-13 14:10:00', B'1'),
    (3, 9, 3, 3, 'Нормальная квартира, но требует небольшого ремонта. За свою цену нормально.', '2026-05-28 09:30:00', B'1'),
    (4, 2, 4, 5, 'Супер! Всё понравилось, обязательно вернёмся!', '2026-06-09 12:00:00', B'1'),
    (5, 9, 5, 4, 'Понравилось, хороший вид из окна, всё чисто.', '2026-06-21 15:00:00', B'1'),
    (6, 2, 6, 3, 'Так себе, мебель старая, нужен ремонт.', '2026-07-08 10:00:00', B'0'),
    (7, 2, 7, 5, 'Шикарная квартира, отличный ремонт, всё новое.', '2026-07-23 16:00:00', B'1'),
    (8, 9, 8, 4, 'Хороший дом, тихий район, есть всё для комфортного проживания.', '2026-08-11 13:00:00', B'1'),
    (9, 2, 9, 5, 'Всё отлично, чисто, уютно, рекомендую!', '2026-08-20 11:00:00', B'1'),
    (10, 9, 10, 2, 'Не понравилось, грязный подъезд, сломанный кран.', '2026-09-09 09:00:00', B'0')
ON CONFLICT (id) DO NOTHING;

-- 28. sluzhba_podderzhki
INSERT INTO sluzhba_podderzhki (id, login, telefon) VALUES
    (1, 'support_anna', '+70001112233'),
    (2, 'support_ivan', '+70001112234'),
    (3, 'support_maria', '+70001112235'),
    (4, 'support_petr', '+70001112236'),
    (5, 'support_elena', '+70001112237')
ON CONFLICT (id) DO NOTHING;

-- 29. zaprosi_podderzhki
INSERT INTO zaprosi_podderzhki (
    id, sluzhba_podderzhki_id, bronirovaniye_id, kartochka_kvartiry_id,
    polzovatel_id, opisanie_problemy, data_podachi, data_resheniya, kommentarii
) VALUES
    (1, 1, 1, 1, 5, 'Не работает домофон, не могу попасть в подъезд', '2026-03-11', '2026-03-12', 'Связались с хозяином, проблема решена'),
    (2, 2, 2, 2, 6, 'Вопрос по залогу: когда вернут после выезда?', '2026-04-06', NULL, 'Ожидаем ответа от арендодателя'),
    (3, 3, 3, 3, 7, 'Сломался кран на кухне, течёт вода', '2026-05-21', '2026-05-23', 'Вызван сантехник, починили'),
    (4, 1, 4, 4, 5, 'Шумные соседи сверху, не дают спать ночью', '2026-06-02', NULL, 'Направлено обращение в управляющую компанию'),
    (5, 2, 5, 5, 10, 'Проблемы с интернетом, часто отключается', '2026-06-12', '2026-06-13', 'Провайдер провёл диагностику, восстановил соединение'),
    (6, 3, 6, 6, 6, 'Нет горячей воды уже второй день', '2026-07-02', '2026-07-03', 'Авария на котельной, устранена'),
    (7, 1, 7, 7, 7, 'Сломался кондиционер, в квартире жарко', '2026-07-16', NULL, 'Ждём мастера для ремонта'),
    (8, 2, 8, 8, 5, 'Проблемы с замком входной двери, трудно открыть', '2026-08-02', '2026-08-03', 'Вызван слесарь, замок заменён'),
    (9, 3, 9, 9, 10, 'Вопрос по оплате: почему списали больше указанной суммы?', '2026-08-13', '2026-08-14', 'Разобрались, ошибка банка, возврат сделан'),
    (10, 1, 10, 10, 6, 'Течёт кран в ванной, нужно починить', '2026-09-02', NULL, 'Вызван сантехник, ожидаем')
ON CONFLICT (id) DO NOTHING;

COMMIT;