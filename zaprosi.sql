--1-й запрос
SELECT
    cour.login,
    COUNT(*) AS kolichestvo_dostavok
FROM "Couriers" cour
JOIN "Orders" orde
    ON cour.id = orde."courierId"
WHERE orde."inDelivery" = true
GROUP BY cour.login;

--2-й запрос
SELECT
    track,
    CASE
        WHEN finished = true THEN 2
        WHEN cancelled = true THEN -1
        WHEN "inDelivery" = true THEN 1
        ELSE 0
    END AS statys
FROM "Orders";
