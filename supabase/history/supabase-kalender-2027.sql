-- ================================================
-- ULTRAWEAR INDOOR — COMPETITIEKALENDER 2027 (seizoen 2026-2027)
-- ================================================
-- Tweede helft van de competitie (3 rondes) uit de nieuwe kalender
-- (competitie-ultrawear-indoor.csv, dec 2026). De wedstrijden t.e.m.
-- 17-12-2026 stonden er al in en kwamen overeen met de nieuwe kalender.
-- Toegepast op de live database op 2026-12-19.
--
-- Idempotent: voegt alleen wedstrijden toe die er nog niet zijn.
-- ================================================

INSERT INTO wedstrijden (datum, tijd, thuisploeg, uitploeg, type, seizoen)
SELECT v.datum, v.tijd, v.thuisploeg, v.uitploeg, 'competitie', '2026-2027'
FROM (VALUES
  ('2027-01-04'::date, '19:00'::time, 'Ultrawear Indoor', 'Vitesse Ampe'),
  ('2027-01-11'::date, '19:00'::time, 'Icebears',         'Ultrawear Indoor'),
  ('2027-01-18'::date, '19:00'::time, 'MVC De Kerels',    'Ultrawear Indoor'),
  ('2027-01-22'::date, '19:00'::time, 'De Dekkers',       'Ultrawear Indoor'),
  ('2027-02-01'::date, '20:00'::time, 'Ultrawear Indoor', 'MVC Young Boys 21'),
  ('2027-02-18'::date, '19:00'::time, 'Incognito',        'Ultrawear Indoor'),
  ('2027-03-04'::date, '20:00'::time, 'Ultrawear Indoor', 'La Belle Fleur'),
  ('2027-03-08'::date, '21:00'::time, 'Ultrawear Indoor', 'FC Sportkaffee'),
  ('2027-03-22'::date, '21:00'::time, 'Ultrawear Indoor', 'Vitesse Ampe'),
  ('2027-04-19'::date, '18:00'::time, 'Paniekzaaiers',    'Ultrawear Indoor'),
  ('2027-04-23'::date, '20:00'::time, 'De Dekkers',       'Ultrawear Indoor'),
  ('2027-04-30'::date, '20:00'::time, 'Ultrawear Indoor', 'La Belle Fleur'),
  ('2027-05-13'::date, '19:00'::time, 'Spectrum',         'Ultrawear Indoor'),
  ('2027-05-21'::date, '19:00'::time, 'Ultrawear Indoor', 'FC Sportkaffee'),
  ('2027-05-25'::date, '20:00'::time, 'Ultrawear Indoor', 'MVC Young Boys 21'),
  ('2027-06-03'::date, '19:00'::time, 'MVC De Kerels',    'Ultrawear Indoor'),
  ('2027-06-10'::date, '21:00'::time, 'Spectrum',         'Ultrawear Indoor'),
  ('2027-06-14'::date, '18:00'::time, 'Paniekzaaiers',    'Ultrawear Indoor'),
  ('2027-06-17'::date, '19:00'::time, 'Incognito',        'Ultrawear Indoor'),
  ('2027-06-21'::date, '19:00'::time, 'Icebears',         'Ultrawear Indoor')
) AS v(datum, tijd, thuisploeg, uitploeg)
WHERE NOT EXISTS (
  SELECT 1 FROM wedstrijden w
  WHERE w.datum = v.datum AND w.tijd = v.tijd
    AND w.thuisploeg = v.thuisploeg AND w.uitploeg = v.uitploeg
);

-- Nieuwe speler in de selectie (persoonsgegevens staan enkel in `leden`,
-- niet in de repo).
INSERT INTO spelers (naam, volgorde) VALUES ('Alexander', 15)
ON CONFLICT (naam) DO NOTHING;
