
--Formulati in limbaj natural si implementati 5 cereri SQL complexe ce vor utiliza, in ansamblul lor, urmatoarele elemente: 


--a)subcereri sincronizate in care intervin cel putin 3 tabele 
--ENUNT: Sa se afiseze jucatorii intr un meci in care cel putin una dintre echipe este din Romania, au marcat mai mult decat media golurilor pe jucator din acel meci.
SELECT DISTINCT j.nume, j.prenume
FROM Participare p
JOIN Jucator j  ON j.ID_jucator = p.ID_jucator
JOIN Meci m     ON m.ID_meci    = p.ID_meci
JOIN Echipa e1  ON e1.ID_echipa = m.ID_echipa1
JOIN Stadion s1 ON s1.ID_stadion = e1.ID_stadion
JOIN Tara t1    ON t1.ID_tara    = s1.ID_tara
JOIN Echipa e2  ON e2.ID_echipa = m.ID_echipa2
JOIN Stadion s2 ON s2.ID_stadion = e2.ID_stadion
JOIN Tara t2    ON t2.ID_tara    = s2.ID_tara
WHERE (t1.nume = 'România' OR t2.nume = 'România')
  AND p.goluri >
      (
        SELECT AVG(p2.goluri)
        FROM Participare p2
        JOIN Meci m2     ON m2.ID_meci    = p2.ID_meci
        JOIN Echipa ee1  ON ee1.ID_echipa = m2.ID_echipa1
        JOIN Stadion ss1 ON ss1.ID_stadion = ee1.ID_stadion
        JOIN Tara tt1    ON tt1.ID_tara    = ss1.ID_tara
        JOIN Echipa ee2  ON ee2.ID_echipa = m2.ID_echipa2
        JOIN Stadion ss2 ON ss2.ID_stadion = ee2.ID_stadion
        JOIN Tara tt2    ON tt2.ID_tara    = ss2.ID_tara
        WHERE m2.ID_meci = m.ID_meci 
          AND (tt1.nume = 'România' OR tt2.nume = 'România')
      )
ORDER BY j.nume, j.prenume; 




--b)subcereri nesincronizate in clauza FROM  + grupari de date, functii grup, filtrare la nivel de grupuri cu subcereri nesincronizate (in clauza de HAVING)
--in care intervin cel putin 3 tabele (in cadrul aceleiasi cereri) 

--ENUNT: Sa se afiseze toti jucatorii si echipele lor, impreuna cu totalul cartonaselor rosii primite in meciuri in care a jucat cel putin o echipa din Romania.
--Pastreaza doar jucatorii al caror total depaseste media cartonaselor rosii per jucator calculata la nivelul tuturor meciurilor.
SELECT
    j.nume,
    j.prenume,
    e.nume AS echipa,
    SUM(p.cartonase_rosii) AS total_rosii
FROM (
    SELECT p.ID_jucator, p.cartonase_rosii
    FROM Participare p
    JOIN Meci     m   ON m.ID_meci    = p.ID_meci
    JOIN Echipa   e1  ON e1.ID_echipa = m.ID_echipa1
    JOIN Stadion  s1  ON s1.ID_stadion = e1.ID_stadion
    JOIN Tara     t1  ON t1.ID_tara    = s1.ID_tara
    JOIN Echipa   e2  ON e2.ID_echipa = m.ID_echipa2
    JOIN Stadion  s2  ON s2.ID_stadion = e2.ID_stadion
    JOIN Tara     t2  ON t2.ID_tara    = s2.ID_tara
    WHERE (t1.nume = 'România' OR t2.nume = 'România')
) p
JOIN Jucator j ON j.ID_jucator = p.ID_jucator
JOIN Echipa  e ON e.ID_echipa  = j.ID_echipa
GROUP BY j.nume, j.prenume, e.nume
HAVING
  SUM(p.cartonase_rosii) >
  (
    SELECT AVG(sub.total_rosii)
    FROM (
      SELECT p2.ID_jucator, SUM(p2.cartonase_rosii) AS total_rosii
      FROM Participare p2
      JOIN Meci   m2   ON m2.ID_meci    = p2.ID_meci
      JOIN Echipa ee1  ON ee1.ID_echipa = m2.ID_echipa1
      JOIN Echipa ee2  ON ee2.ID_echipa = m2.ID_echipa2
      GROUP BY p2.ID_jucator
    ) sub
  )
ORDER BY total_rosii DESC, j.nume, j.prenume; 


--c)ordonari si utilizarea functiilor NVL si DECODE (in cadrul aceleiasi cereri) 
--ENUNT: Sa se afiseze lista antrenorilor ordonata dupa nume, cu utilizarea functiilor NVL si DECODE.
SELECT a.nume, a.prenume, NVL(A.specializare, 'Necunoscut') AS specializare,
       DECODE(a.specializare, 
              'Antrenor Principal', 'p',
              'Antrenor Secund', 's',
              'o') AS tip_antrenor
FROM Antrenor a
ORDER BY a.nume ASC;

--d)) utilizarea a cel putin 2 functii pe siruri de caractere, 2 functii pe date calendaristice, a cel pu?in unei expresii CASE 
--ENUNT: Sa se afiseze statistici despre sponsori si durata contractului, cu UPPER, SUBSTR, SYSDATE, CASE.

SELECT s.nume,
       UPPER(s.nume) AS nume_mare,
       SUBSTR(s.nume, 1, 5) AS scurt,
       ROUND(s.suma_contract / 1000, 2) AS suma_mii,
       TRUNC(SYSDATE - s.data_start_contract) AS zile_contract,
       CASE 
         WHEN s.suma_contract > 800000 THEN 'Premium'
         WHEN s.suma_contract > 500000 THEN 'Standard'
         ELSE 'Basic'
       END AS categorie
FROM Sponsor s;


--e)utilizarea a cel pu?in 1 bloc de cerere (clauza WITH)
--ENUNT: Folositi un bloc WITH pentru a arata media golurilor per echipa.

WITH MediaGoluri AS (
  SELECT e.ID_echipa, AVG(p.goluri) AS media_goluri
  FROM Participare p
  JOIN Jucator j ON p.ID_jucator = j.ID_jucator
  JOIN Echipa e ON j.ID_echipa = e.ID_echipa
  GROUP BY e.ID_echipa
)
SELECT e.nume AS echipa, mg.media_goluri
FROM MediaGoluri mg
JOIN Echipa e ON e.ID_echipa = mg.ID_echipa;

--Implementarea a 3 operatii de actualizare si de suprimare a datelor utilizand subcereri. 

--a)Creste suma contractelor sponsorilor care sustin echipe ce au jucat în cel putin 6 meciuri

UPDATE Sponsor
SET suma_contract = suma_contract * 1.15
WHERE ID_echipa IN (
    SELECT ID_echipa
    FROM (
        SELECT ID_echipa, COUNT(*) AS nr_meciuri
        FROM (
            SELECT ID_echipa1 AS ID_echipa FROM Meci
            UNION ALL
            SELECT ID_echipa2 FROM Meci
        )
        GROUP BY ID_echipa
        HAVING COUNT(*) >= 6
    )
);

Select * from Sponsor;
COMMIT;
ROLLBACK;

--b)Sterge arbitrii care nu au arbitrat niciun meci

DELETE FROM Arbitru
WHERE ID_arbitru NOT IN (
    SELECT DISTINCT ID_arbitru
    FROM Meci
);

--c)Modifica nivelul de risc al strategiilor utilizate de echipe care au pierdut toate meciurile

UPDATE Strategie
SET nivel_risc = 'Mare'
WHERE ID_strategie IN (
    SELECT DISTINCT e.ID_strategie
    FROM Echipa e
    WHERE NOT EXISTS (
        SELECT 1
        FROM Meci m
        WHERE (e.ID_echipa = m.ID_echipa1 AND m.scor_echipa1 > m.scor_echipa2)
           OR (e.ID_echipa = m.ID_echipa2 AND m.scor_echipa2 > m.scor_echipa1)
    )
);

-- Crearea unei vizualizari complexe. Dati un exemplu de operatie LMD permisa pe vizualizarea respectiva si un exemplu de operatie LMD nepermisa. 

CREATE OR REPLACE VIEW Echipe_Info AS
SELECT 
    e.ID_echipa,
    e.nume AS nume_echipa,
    s.nume AS nume_sponsor,
    s.suma_contract,
    st.nume AS nume_stadion,
    st.oras,
    st.capacitate
FROM Echipa e
JOIN Sponsor s ON e.ID_echipa = s.ID_echipa
JOIN Stadion st ON e.ID_stadion = st.ID_stadion;

Select * from Echipe_Info;

--select

SELECT * FROM Echipe_Info
WHERE capacitate > 60000 AND suma_contract > 800000;


--nepermisa

INSERT INTO Echipe_Info (ID_echipa, nume_echipa, nume_sponsor, suma_contract, nume_stadion, oras, capacitate)
VALUES (10, 'FC Noua', 'Sponsor X', 500000, 'Arena Noua', 'Oras Nou', 20000);





-- Formulati in limbaj natural si implementati in SQL: o cerere ce utilizeaza operatia outer-join pe minimum 4 tabele, o cerere ce utilizeaza operatia division si o cerere care implementeaza analiza top-n.

--a) Afisati toate echipele, impreuna cu informatii despre stadion si tara in care se afla stadionul.

SELECT 
  e.nume AS echipa,
  s.nume AS sponsor,
  st.nume AS stadion,
  t.nume AS tara
FROM Echipa e
LEFT JOIN Sponsor s ON e.ID_echipa = s.ID_echipa
LEFT JOIN Stadion st ON e.ID_stadion = st.ID_stadion
LEFT JOIN Tara t ON st.ID_tara = t.ID_tara;

--b)Sa se afiseze echipele care au jucat în cel putin un meci din toate competitiile existente.”

SELECT e.ID_echipa, e.nume
FROM Echipa e
WHERE NOT EXISTS (
    SELECT c.ID_competitie
    FROM Competitie c
    WHERE NOT EXISTS (
        SELECT 1
        FROM Meci m
        WHERE c.ID_competitie = m.ID_competitie
        AND (m.ID_echipa1 = e.ID_echipa OR m.ID_echipa2 = e.ID_echipa)
    )
);

--c)Afisati top 3 jucatori cu cele mai multe goluri marcate.

SELECT *
FROM (
  SELECT p.ID_jucator, j.nume, j.prenume, SUM(p.goluri) AS total_goluri
  FROM Participare p
  JOIN Jucator j ON p.ID_jucator = j.ID_jucator
  GROUP BY p.ID_jucator, j.nume, j.prenume
  ORDER BY total_goluri DESC
)
WHERE ROWNUM <= 3;


