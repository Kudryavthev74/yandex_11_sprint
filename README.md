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

результат sql2.png или https://github.com/Kudryavthev74/yandex_11_sprint/blob/Kudryavthev74-patch-2/sql2.png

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
результат можно посмотреть в test.png или https://github.com/Kudryavthev74/yandex_11_sprint/blob/Kudryavthev74-patch-2/test.png

Запуск автотеста:

Открыть проект в Visual Studio Code.
В левой панели открыть раздел Testing — значок с колбочкой.
Visual Studio Code автоматически обнаружит файл test_aut.py и тест test_create_order_and_get_order_by_track.
Нажать кнопку Run Test (▶) рядом с тестом или кнопку запуска всех тестов.
После выполнения результата можно увидеть в панели тестирования.


При успешном прохождении теста будет отображено:

test_aut.py::test_create_order_and_get_order_by_track PASSED
1 passed

Статус PASSED означает, что автотест успешно выполнен.

Автоматизированный тест проверяет, что после создания заказа его данные доступны по номеру трека и сервер возвращает HTTP-код 200.

SQL-запросы позволяют дополнительно проверять данные о заказах непосредственно в базе данных.
