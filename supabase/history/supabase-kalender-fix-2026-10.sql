-- ================================================
-- ULTRAWEAR INDOOR — KALENDER-CORRECTIES (okt 2026)
-- ================================================
-- Vergelijking met https://www.mvvkuurne.be/competitie (2026-09-30):
--   1. Ultrawear Indoor – MVC Young Boys 21 staat op de site op
--      ma 12-10-2026 19:00 (import had do 15-10-2026 20:00).
--   2. Bekerwedstrijd Icebears – Ultrawear Indoor (ma 14-12-2026 20:00)
--      ontbrak.
--
-- Idempotent: veilig om opnieuw te draaien. Draai in de SQL-editor.
-- ================================================

-- 1. Young Boys verplaatsen (alleen als er nog geen uitslag is)
UPDATE wedstrijden
SET datum = '2026-10-12', tijd = '19:00'
WHERE seizoen = '2026-2027'
  AND thuisploeg = 'Ultrawear Indoor'
  AND uitploeg = 'MVC Young Boys 21'
  AND datum = '2026-10-15'
  AND tijd = '20:00';

-- 2. Bekerwedstrijd toevoegen
INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, type, seizoen)
SELECT '2026-12-14'::date, '20:00'::time, 'Icebears', 'Ultrawear Indoor', 'beker', '2026-2027'
WHERE NOT EXISTS (
  SELECT 1 FROM wedstrijden w
  WHERE w.datum = '2026-12-14' AND w.tijd = '20:00'
    AND w.thuisploeg = 'Icebears' AND w.uitploeg = 'Ultrawear Indoor'
);

-- ================================================
-- Controleer met:
--   SELECT datum, tijd, thuisploeg, uitploeg, type FROM wedstrijden
--   WHERE seizoen = '2026-2027' ORDER BY datum;
-- ================================================
