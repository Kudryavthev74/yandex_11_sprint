Тестирование API и базы данных

Описание проекта
Проект посвящён тестированию API сервиса и проверке данных в базе данных.

SQL-запросы
можно посмотреть в zaprosi.sql или здесь:
1-й: 
SELECT
    cour.login,
    COUNT(*) AS kolichestvo_dostavok
FROM "Couriers" cour
JOIN "Orders" orde
    ON cour.id = orde."courierId"
WHERE orde."inDelivery" = true
GROUP BY cour.login;

результат: sql1.png или https://github.com/Kudryavthev74/yandex_11_sprint/blob/Kudryavthev74-patch-2/sql1.png

2-й:
SELECT
    track,
    CASE
        WHEN finished = true THEN 2
        WHEN cancelled = true THEN -1
        WHEN "inDelivery" = true THEN 1
        ELSE 0
    END AS statys
FROM "Orders";

результат sql2.png

Автоматизация API-теста

Автоматизирован следующий сценарий:

Клиент создаёт заказ.
Из ответа сохраняется номер трека заказа.
Выполняется запрос на получение заказа по номеру трека.
Проверяется, что сервер возвращает HTTP-код 200.

Структура проекта
configuration.py — URL сервера и пути API.
data.py — данные для создания заказа и заголовки запросов.
sender_stand_request.py — функции для отправки HTTP-запросов.
test_aut.py — автоматизированный тест создания заказа и получения заказа по треку.
результат можно посмотреть в test.png
