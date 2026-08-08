#Кудрявцев Михаил, 45-я когорта, Финальный проект, QA
import sender_stand_request
import data


def test_na_sozdanie_zakaza_i_poluchenie_zakaza_po_track_nomeru():

    # 1.на создание
    response = sender_stand_request.new_order(data.order_body)

    # 2. на сохранение
    track = response.json()["track"]

    # 3. на получение
    response = sender_stand_request.order_track(track)

    # 4. проверка кода
    assert response.status_code == 200