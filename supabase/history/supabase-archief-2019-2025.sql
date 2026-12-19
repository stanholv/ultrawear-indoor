-- ================================================
-- ULTRAWEAR INDOOR — ARCHIEF 2019-2020 t/m 2024-2025
-- ================================================
-- Oude seizoenen uit de topschuttersbestanden (Topschutters 2020.xlsx,
-- Topschutters 2021.ods, Topschutters22-23.xlsx, Topschutters24.xlsx,
-- Topschutters25.xlsx). Toegepast op de live database op 2026-12-19.
--
-- Belangrijk:
--   * DATUMS ZIJN GESCHAT (bronbestanden hebben geen datums): de wedstrijden
--     staan in de juiste volgorde, verspreid over sept–juni, tijd 20:00.
--     Elke rij heeft 'datum geschat' in opmerkingen.
--   * 2021-2022 ontbreekt (geen bronbestand).
--   * 2024-2025 heeft geen uitslagen, alleen spelersstatistieken.
--   * Seizoenen zonder selectielijst (2019-20, 2020-21, 2022-23): enkel wie
--     scoorde staat als aanwezig.
--   * Byes zijn overgeslagen; forfaits staan met forfait = true zonder stats.
--   * Paniekzaaier/Vloerwerker/Spookdoelpunt → owngoals op de wedstrijd.
--
-- Idempotent: ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING; bij een
-- bestaande wedstrijd worden ook geen stats opnieuw toegevoegd.
-- ================================================

-- ---------------- 2019-2020 (4 wedstrijden, bron: Topschutters 2020.xlsx) ----------------
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2019-09-02', '20:00', 'Paniekzaaiers', 'Ultrawear Indoor', '5-3', 5, 3, 'competitie', false, 0, '2019-2020', 'Geïmporteerd uit Topschutters 2020.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mathieu', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Stan', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2019-12-09', '20:00', 'Sportvrienden Kuurne', 'Ultrawear Indoor', '5-5', 5, 5, 'competitie', false, 0, '2019-2020', 'Geïmporteerd uit Topschutters 2020.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-03-09', '20:00', 'Ultrawear Indoor', 'Goalkick Murphy''s', '3-7', 3, 7, 'competitie', false, 0, '2019-2020', 'Geïmporteerd uit Topschutters 2020.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Slekke', true, 2, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-06-15', '20:00', 'Ultrawear Indoor', 'Hollywood', '10-4', 10, 4, 'competitie', false, 0, '2019-2020', 'Geïmporteerd uit Topschutters 2020.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mats', true, 3, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 3, 0, 0), ('Vik', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);

-- ---------------- 2020-2021 (21 wedstrijden, bron: Topschutters 2021.ods) ----------------
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-09-07', '20:00', 'Ultrawear Indoor', 'Goalkick Murphy''s', '1-8', 1, 8, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Rette', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-09-21', '20:00', 'SNA Da Franco', 'Ultrawear Indoor', '10-6', 10, 6, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mathieu', true, 1, 0, 0), ('Slekke', true, 3, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-10-05', '20:00', 'Ultrawear Indoor', 'Hollywood', '17-2', 17, 2, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 5, 0, 0), ('Mathieu', true, 1, 0, 0), ('Rette', true, 4, 0, 0), ('Slekke', true, 4, 0, 0), ('Vik', true, 3, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-10-19', '20:00', 'Vitesse Deerlijk', 'Ultrawear Indoor', '7-3', 7, 3, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Rette', true, 1, 0, 0), ('Slekke', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-11-02', '20:00', 'Sportkaffee@Kuurne', 'Ultrawear Indoor', '2-7', 2, 7, 'competitie', false, 1, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Lukas', true, 1, 0, 0), ('Mathieu', true, 1, 0, 0), ('Wanny', true, 4, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-11-16', '20:00', 'Ultrawear Indoor', 'MVC Njisten', '10-0', 10, 0, 'competitie', true, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat; forfait')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id;
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-11-30', '20:00', 'Ultrawear Indoor', 'Gulden Hert', '7-3', 7, 3, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mathieu', true, 2, 0, 0), ('Mats', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Vik', true, 3, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-12-14', '20:00', 'La Belle Fleur', 'Ultrawear Indoor', '3-7', 3, 7, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 1, 0, 0), ('Lukas', true, 3, 0, 0), ('Slekke', true, 2, 0, 0), ('Vik', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2020-12-28', '20:00', 'Vitesse Ampe', 'Ultrawear Indoor', '1-5', 1, 5, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mats', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Stan', true, 1, 0, 0), ('Vik', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-01-11', '20:00', 'MVC Souffleur', 'Ultrawear Indoor', '2-6', 2, 6, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat; doelpuntenmakers onvolledig in bronbestand (2 van 6)')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Stan', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-01-25', '20:00', 'Ultrawear Indoor', 'Kristal Cleaning', '10-0', 10, 0, 'competitie', true, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat; forfait')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id;
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-02-08', '20:00', 'Ultrawear Indoor', 'MVC De Kerels', '4-4', 4, 4, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 1, 0, 0), ('Mats', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-02-22', '20:00', 'Paniekzaaiers', 'Ultrawear Indoor', '4-3', 4, 3, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mats', true, 1, 0, 0), ('Vik', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-03-08', '20:00', 'Goalkick Murphy''s', 'Ultrawear Indoor', '5-3', 5, 3, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat; doelpuntenmakers onvolledig in bronbestand (0 van 3)')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id;
INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-03-22', '20:00', 'Ultrawear Indoor', 'SNA Da Franco', '6-2', 6, 2, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat; doelpuntenmakers onvolledig in bronbestand (0 van 6)')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id;
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-04-05', '20:00', 'Ultrawear Indoor', 'MVC Souffleur', '7-5', 7, 5, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat; doelpuntenmakers onvolledig in bronbestand (5 van 7)')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 1, 0, 0), ('Mats', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Robbert', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-04-19', '20:00', 'Hollywood', 'Ultrawear Indoor', '9-8', 9, 8, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Lukas', true, 1, 0, 0), ('Rette', true, 3, 0, 0), ('Slekke', true, 3, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-05-03', '20:00', 'Ultrawear Indoor', 'Vitesse Deerlijk', '4-6', 4, 6, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Lukas', true, 1, 0, 0), ('Slekke', true, 3, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-05-17', '20:00', 'Ultrawear Indoor', 'Sportkaffee@Kuurne', '8-7', 8, 7, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mats', true, 2, 0, 0), ('Robbert', true, 2, 0, 0), ('Slekke', true, 3, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-05-31', '20:00', 'MVC Njisten', 'Ultrawear Indoor', '0-10', 0, 10, 'competitie', true, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat; forfait, uitslag aangenomen')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id;
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2021-06-14', '20:00', 'Gulden Hert', 'Ultrawear Indoor', '5-4', 5, 4, 'competitie', false, 0, '2020-2021', 'Geïmporteerd uit Topschutters 2021.ods; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mats', true, 2, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);

-- ---------------- 2022-2023 (28 wedstrijden, bron: Topschutters22-23.xlsx) ----------------
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-09-05', '20:00', 'Ultrawear Indoor', 'Vitesse Ampe', '5-2', 5, 2, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Vik', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-09-12', '20:00', 'Ultrawear Indoor', 'Vitesse Deerlijk', '3-10', 3, 10, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Slekke', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-09-26', '20:00', 'Paniekzaaiers', 'Ultrawear Indoor', '3-8', 3, 8, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Slekke', true, 2, 0, 0), ('Vik', true, 2, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-10-03', '20:00', 'Ultrawear Indoor', 'MVC Frites à l''heure', '8-6', 8, 6, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 3, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 3, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-10-17', '20:00', 'De Platze', 'Ultrawear Indoor', '7-5', 7, 5, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Vik', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-10-24', '20:00', 'Warehouse Derudder', 'Ultrawear Indoor', '9-4', 9, 4, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Slekke', true, 2, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-11-07', '20:00', 'Ultrawear Indoor', 'MVC Souffleur', '5-4', 5, 4, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-11-14', '20:00', 'Frituur De Beke', 'Ultrawear Indoor', '7-4', 7, 4, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-11-28', '20:00', 'Ultrawear Indoor', 'Hollywood', '7-4', 7, 4, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Lukas', true, 3, 0, 0), ('Rette', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-12-05', '20:00', 'El Floro Doro', 'Ultrawear Indoor', '9-6', 9, 6, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Rette', true, 2, 0, 0), ('Slekke', true, 4, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-12-19', '20:00', 'Ultrawear Indoor', 'FC Sportkaffee', '8-7', 8, 7, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 3, 0, 0), ('Stan', true, 3, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2022-12-26', '20:00', 'Icebears', 'Ultrawear Indoor', '7-3', 7, 3, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Pieter', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-01-09', '20:00', 'MVC De Kerels', 'Ultrawear Indoor', '3-5', 3, 5, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Pieter', true, 1, 0, 0), ('Wanny', true, 3, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-01-16', '20:00', 'La Belle Fleur', 'Ultrawear Indoor', '6-4', 6, 4, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Nicolas', true, 1, 0, 0), ('Pieter', true, 2, 0, 0), ('Stan', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-01-30', '20:00', 'Vitesse Ampe', 'Ultrawear Indoor', '0-11', 0, 11, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Pieter', true, 2, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Stan', true, 1, 0, 0), ('Wanny', true, 4, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-02-06', '20:00', 'Vitesse Deerlijk', 'Ultrawear Indoor', '8-7', 8, 7, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Pieter', true, 2, 0, 0), ('Slekke', true, 4, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-02-20', '20:00', 'Ultrawear Indoor', 'Paniekzaaiers', '10-1', 10, 1, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Didier', true, 1, 0, 0), ('Nicolas', true, 1, 0, 0), ('Pieter', true, 2, 0, 0), ('Slekke', true, 3, 0, 0), ('Stan', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-02-27', '20:00', 'MVC Frites à l''heure', 'Ultrawear Indoor', '10-4', 10, 4, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-03-13', '20:00', 'Ultrawear Indoor', 'De Platze', '7-1', 7, 1, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Mats', true, 1, 0, 0), ('Rette', true, 2, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-03-20', '20:00', 'Ultrawear Indoor', 'Warehouse Derudder', '5-12', 5, 12, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Mats', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-04-03', '20:00', 'MVC Souffleur', 'Ultrawear Indoor', '6-4', 6, 4, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-04-10', '20:00', 'Frituur De Beke', 'Ultrawear Indoor', '8-4', 8, 4, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 1, 0, 0), ('Pieter', true, 1, 0, 0), ('Slekke', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-04-24', '20:00', 'Hollywood', 'Ultrawear Indoor', '0-10', 0, 10, 'competitie', true, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat; forfait')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id;
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-05-01', '20:00', 'Ultrawear Indoor', 'El Floro Doro', '8-11', 8, 11, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mats', true, 1, 0, 0), ('Pieter', true, 3, 0, 0), ('Slekke', true, 3, 0, 0), ('Stan', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-05-15', '20:00', 'FC Sportkaffee', 'Ultrawear Indoor', '4-11', 4, 11, 'competitie', false, 1, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 3, 0, 0), ('Pieter', true, 2, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 3, 0, 0), ('Stan', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-05-22', '20:00', 'Ultrawear Indoor', 'Icebears', '5-6', 5, 6, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat; uitslag 5 - 6 wijkt af van de som van de doelpunten (6)')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Pieter', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 4, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-06-05', '20:00', 'Ultrawear Indoor', 'MVC De Kerels', '4-7', 4, 7, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Pieter', true, 2, 0, 0), ('Stan', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-06-12', '20:00', 'Ultrawear Indoor', 'La Belle Fleur', '11-3', 11, 3, 'competitie', false, 0, '2022-2023', 'Geïmporteerd uit Topschutters22-23.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 4, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 2, 0, 0), ('Stan', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);

-- ---------------- 2023-2024 (28 wedstrijden, bron: Topschutters24.xlsx) ----------------
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-09-04', '20:00', 'Ultrawear Indoor', 'Vitesse Ampe', '5-2', 5, 2, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Mats', true, 1, 0, 0), ('Pieter', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 1, 0, 0), ('Stan', true, 0, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-09-11', '20:00', 'Ultrawear Indoor', 'Paniekzaaiers', '7-4', 7, 4, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 0, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 3, 0, 0), ('Stan', true, 0, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-09-25', '20:00', 'Vitesse Deerlijk', 'Ultrawear Indoor', '10-0', 10, 0, 'competitie', true, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat; forfait')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id;
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-10-02', '20:00', 'Dekeyser Immo', 'Ultrawear Indoor', '3-4', 3, 4, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Didier', true, 2, 0, 0), ('Nicolas', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 0, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-10-16', '20:00', 'Icebears', 'Ultrawear Indoor', '3-15', 3, 15, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Mats', true, 0, 0, 0), ('Pieter', true, 4, 0, 0), ('Rette', true, 2, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 3, 0, 0), ('Wanny', true, 5, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-10-23', '20:00', 'Ultrawear Indoor', 'Paniekzaaiers', '6-6', 6, 6, 'competitie', false, 1, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 3, 0, 0), ('Stan', true, 0, 0, 0), ('Wanny', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-11-06', '20:00', 'De Kroone United', 'Ultrawear Indoor', '4-3', 4, 3, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Mats', true, 0, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 2, 0, 0), ('Stan', true, 0, 0, 0), ('Vik', true, 0, 0, 0), ('Wanny', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-11-13', '20:00', 'Ultrawear Indoor', 'I.G. Vloerwerken', '8-4', 8, 4, 'competitie', false, 1, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 2, 0, 0), ('Mats', true, 0, 0, 0), ('Nicolas', true, 0, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 2, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-11-27', '20:00', 'Ultrawear Indoor', 'Decolo', '5-8', 5, 8, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Pieter', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 5, 0, 0), ('Wanny', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-12-04', '20:00', 'MVC De Kerels', 'Ultrawear Indoor', '6-5', 6, 5, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 1, 0, 0), ('Pieter', true, 3, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-12-18', '20:00', 'Frituur De Beke', 'Ultrawear Indoor', '9-7', 9, 7, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Nicolas', true, 0, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 3, 0, 0), ('Stan', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2023-12-25', '20:00', 'Ultrawear Indoor', 'FC Biga''s', '7-4', 7, 4, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 3, 0, 0), ('Mats', true, 0, 0, 0), ('Nicolas', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 1, 0, 0), ('Stan', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-01-08', '20:00', 'Ultrawear Indoor', 'Dekeyser Immo', '4-4', 4, 4, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Mats', true, 2, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-01-15', '20:00', 'Ultrawear Indoor', 'Vitesse Ampe', '8-2', 8, 2, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Didier', true, 0, 0, 0), ('Mats', true, 1, 0, 0), ('Pieter', true, 3, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-01-29', '20:00', 'Ultrawear Indoor', 'La Belle Fleur', '10-10', 10, 10, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Mats', true, 1, 0, 0), ('Nicolas', true, 0, 0, 0), ('Pieter', true, 3, 0, 0), ('Slekke', true, 2, 0, 0), ('Stan', true, 0, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-02-05', '20:00', 'Ultrawear Indoor', 'Paniekzaaiers', '10-6', 10, 6, 'beker', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Didier', true, 3, 0, 0), ('Nicolas', true, 0, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 1, 0, 0), ('Stan', true, 1, 0, 0), ('Wanny', true, 3, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-02-19', '20:00', 'Paniekzaaiers', 'Ultrawear Indoor', '8-6', 8, 6, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Mats', true, 1, 0, 0), ('Nicolas', true, 0, 0, 0), ('Pieter', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 4, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-02-26', '20:00', 'Ultrawear Indoor', 'Vitesse Deerlijk', '6-8', 6, 8, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Pieter', true, 2, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 2, 0, 0), ('Stan', true, 0, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-03-11', '20:00', 'Ultrawear Indoor', 'MVC Frites à l''heure', '7-7', 7, 7, 'beker', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Nicolas', true, 0, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 2, 0, 0), ('Stan', true, 1, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-03-18', '20:00', 'Ultrawear Indoor', 'Icebears', '10-0', 10, 0, 'competitie', true, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat; forfait')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id;
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-04-01', '20:00', 'Ultrawear Indoor', 'De Kroone United', '2-9', 2, 9, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Mats', true, 1, 0, 0), ('Pieter', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 0, 0, 0), ('Vik', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-04-08', '20:00', 'Ultrawear Indoor', 'Seizoeners', '4-10', 4, 10, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Didier', true, 0, 0, 0), ('Mats', true, 1, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-04-22', '20:00', 'I.G. Vloerwerken', 'Ultrawear Indoor', '9-0', 9, 0, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Pieter', true, 0, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 0, 0, 0), ('Toby', true, 0, 0, 0), ('Vik', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-04-29', '20:00', 'Decolo', 'Ultrawear Indoor', '3-9', 3, 9, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Didier', true, 1, 0, 0), ('Rette', true, 2, 0, 0), ('Stan', true, 0, 0, 0), ('Vik', true, 3, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-05-13', '20:00', 'Ultrawear Indoor', 'MVC De Kerels', '3-3', 3, 3, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mats', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 0), ('Stan', true, 0, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-05-20', '20:00', 'Ultrawear Indoor', 'Frituur De Beke', '3-11', 3, 11, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Mats', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 1, 0, 0), ('Stan', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-06-03', '20:00', 'FC Biga''s', 'Ultrawear Indoor', '5-4', 5, 4, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat; uitslag 5 - 4 wijkt af van de som van de doelpunten (5)')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Rette', true, 0, 0, 0), ('Slekke', true, 2, 0, 0), ('Stan', true, 0, 0, 0), ('Vik', true, 2, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-06-10', '20:00', 'Vitesse Ampe', 'Ultrawear Indoor', '1-8', 1, 8, 'competitie', false, 0, '2023-2024', 'Geïmporteerd uit Topschutters24.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Didier', true, 1, 0, 0), ('Mats', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 2, 0, 0), ('Stan', true, 0, 0, 0), ('Vik', true, 2, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);

-- ---------------- 2024-2025 (31 wedstrijden, bron: Topschutters25.xlsx) ----------------
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-09-02', '20:00', 'Ultrawear Indoor', 'Icebears', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Elias', true, 0, 0, 0), ('Mats', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 2, 0, 0), ('Stan', true, 0, 0, 0), ('Wanny', true, 9, 0, 2)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-09-09', '20:00', 'I.G. Vloerwerken', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Elias', true, 1, 0, 0), ('Mats', true, 1, 0, 0), ('Nicolas', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 3, 0, 2), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-09-23', '20:00', 'Ultrawear Indoor', 'Paniekzaaiers', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 3, 0, 0), ('Elias', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 2, 0, 1), ('Vik', true, 4, 0, 1), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-09-30', '20:00', 'FC Sportkaffee', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Elias', true, 0, 0, 0), ('Nicolas', true, 0, 0, 0), ('Rette', true, 2, 0, 0), ('Slekke', true, 2, 0, 2), ('Stan', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-10-07', '20:00', 'Ultrawear Indoor', 'Seizoeners', NULL, NULL, NULL, 'beker', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat; thuis/uit onbekend')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Elias', true, 0, 0, 0), ('Rette', true, 2, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-10-21', '20:00', 'Vitesse Ampe', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Elias', true, 0, 0, 0), ('Mats', true, 0, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 0, 0, 0), ('Vik', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-10-28', '20:00', 'La Belle Fleur', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Mats', true, 1, 0, 0), ('Nicolas', true, 0, 0, 0), ('Rette', true, 3, 0, 0), ('Stan', true, 2, 0, 0), ('Toby', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-11-04', '20:00', 'Frituur De Beke', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Nicolas', true, 0, 0, 0), ('Pieter', true, 2, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 3, 0, 2), ('Stan', true, 0, 0, 0), ('Vik', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-11-18', '20:00', 'Ultrawear Indoor', 'Union Vertila', NULL, NULL, NULL, 'beker', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat; thuis/uit onbekend')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 1, 0, 0), ('Elias', true, 0, 0, 0), ('Mats', true, 1, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 1), ('Stan', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-11-25', '20:00', 'MVC De Kerels', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Elias', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 2, 0, 1), ('Stan', true, 1, 0, 0), ('Vik', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-12-02', '20:00', 'Ultrawear Indoor', 'The Reds Army', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mats', true, 0, 0, 0), ('Pieter', true, 3, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 2, 0, 0), ('Stan', true, 2, 0, 0), ('Vik', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-12-16', '20:00', 'Paniekzaaiers', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Elias', true, 0, 0, 0), ('Mats', true, 2, 0, 1), ('Pieter', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Stan', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-12-23', '20:00', 'Ultrawear Indoor', 'FC Sportkaffee', NULL, NULL, NULL, 'beker', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat; thuis/uit onbekend')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Elias', true, 1, 0, 0), ('Mats', true, 2, 0, 0), ('Rette', true, 3, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2024-12-30', '20:00', 'Ultrawear Indoor', 'I.G. Vloerwerken', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Mats', true, 3, 0, 1), ('Nicolas', true, 0, 0, 0), ('Pieter', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 3, 0, 1)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-01-13', '20:00', 'Ultrawear Indoor', 'MVC De Kerels', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 1, 0, 0), ('Didier', true, 1, 0, 0), ('Elias', true, 0, 0, 0), ('Mats', true, 0, 0, 0), ('Pieter', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-01-20', '20:00', 'Ultrawear Indoor', 'FC Sportkaffee', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Didier', true, 0, 0, 0), ('Mats', true, 0, 0, 0), ('Pieter', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 0, 0, 0), ('Vik', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-01-27', '20:00', 'Ultrawear Indoor', 'Union Vertila', NULL, NULL, NULL, 'beker', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat; thuis/uit onbekend')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 2, 0, 0), ('Didier', true, 0, 0, 0), ('Mats', true, 0, 0, 0), ('Nicolas', true, 1, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 1)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-02-10', '20:00', 'Ultrawear Indoor', 'La Belle Fleur', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 5, 0, 0), ('Mats', true, 5, 0, 1), ('Rette', true, 1, 0, 0), ('Slekke', true, 5, 0, 0), ('Stan', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-02-17', '20:00', 'The Reds Army', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Elias', true, 2, 0, 0), ('Nicolas', true, 0, 0, 0), ('Rette', true, 2, 0, 0), ('Slekke', true, 2, 0, 1), ('Stan', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-02-24', '20:00', 'Ultrawear Indoor', 'Seizoeners', NULL, NULL, NULL, 'beker', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat; thuis/uit onbekend')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 0, 0, 0), ('Elias', true, 0, 0, 0), ('Slekke', true, 2, 0, 0), ('Stan', true, 0, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-03-10', '20:00', 'Vitesse Ampe', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Elias', true, 1, 0, 0), ('Mats', true, 0, 0, 0), ('Nicolas', true, 0, 0, 0), ('Pieter', true, 2, 0, 0), ('Rette', true, 3, 0, 0), ('Slekke', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-03-17', '20:00', 'Frituur De Beke', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Mats', true, 0, 0, 0), ('Nicolas', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 3, 0, 0), ('Stan', true, 0, 0, 0), ('Vik', true, 1, 0, 0), ('Wanny', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-03-24', '20:00', 'Icebears', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat; geen spelersgegevens in bronbestand')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id;
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-04-07', '20:00', 'Ultrawear Indoor', 'Icebears', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 0, 0, 0), ('Mats', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 3, 0, 2), ('Stan', true, 0, 0, 0), ('Wanny', true, 3, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-04-14', '20:00', 'I.G. Vloerwerken', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 0, 0, 0), ('Mats', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 3, 0, 2), ('Vik', true, 3, 0, 0), ('Wanny', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-04-21', '20:00', 'Ultrawear Indoor', 'Paniekzaaiers', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Mats', true, 0, 0, 0), ('Nicolas', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 1, 0, 1), ('Stan', true, 1, 0, 0), ('Wanny', true, 1, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-05-05', '20:00', 'FC Sportkaffee', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Rette', true, 2, 0, 0), ('Slekke', true, 3, 0, 0), ('Stan', true, 0, 0, 0), ('Vik', true, 3, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-05-12', '20:00', 'Ultrawear Indoor', 'Vitesse Ampe', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 1, 0, 0), ('Mats', true, 0, 0, 0), ('Nicolas', true, 0, 0, 0), ('Rette', true, 1, 0, 0), ('Slekke', true, 2, 0, 1), ('Stan', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-05-19', '20:00', 'La Belle Fleur', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Didier', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 0, 0, 0), ('Wanny', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-06-02', '20:00', 'Frituur De Beke', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Mats', true, 0, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 0, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
WITH w AS (
  INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, uitslag, thuisscore, uitscore, type, forfait, owngoals, seizoen, opmerkingen)
  VALUES ('2025-06-09', '20:00', 'MVC De Kerels', 'Ultrawear Indoor', NULL, NULL, NULL, 'competitie', false, 0, '2024-2025', 'Geïmporteerd uit Topschutters25.xlsx; datum geschat')
  ON CONFLICT ON CONSTRAINT unique_wedstrijd DO NOTHING RETURNING id
)
INSERT INTO speler_stats (wedstrijd_id, speler_naam, aanwezig, doelpunten, penalty, corner)
SELECT w.id, v.* FROM w, (VALUES ('Brian', true, 0, 0, 0), ('Didier', true, 0, 0, 0), ('Mats', true, 1, 0, 0), ('Rette', true, 0, 0, 0), ('Slekke', true, 0, 0, 0), ('Stan', true, 0, 0, 0), ('Wanny', true, 2, 0, 0)) AS v(speler_naam, aanwezig, doelpunten, penalty, corner);
