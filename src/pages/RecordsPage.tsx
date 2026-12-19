import { useEffect, useState, useMemo } from 'react';
import { motion } from 'framer-motion';
import { Award } from 'lucide-react';
import { useWedstrijden } from '../hooks/useWedstrijden';
import { useSeizoen } from '../hooks/useSeizoen';
import { Wedstrijd, isGespeeld, scoreVan, teltVoorStats, vandaagISO } from '../lib/types';
import { seizoenVanWedstrijd } from '../lib/seizoen';
import { haalAlleRijen } from '../lib/haalAlleRijen';

const fmtDate = (d: string) =>
  new Date(d).toLocaleDateString('nl-BE', { day: 'numeric', month: 'short', year: 'numeric' });

// Oude seizoenen hebben geschatte datums — all-time records tonen daarom het
// seizoen i.p.v. de datum.
const fmtSeizoen = (s: string) => `seizoen ${s.replace('-', '–')}`;

const ONS = 'Ultrawear Indoor';

interface RecordItem {
  icon: string;
  label: string;
  value: string;
  detail?: string;
}

interface StatRij {
  wedstrijd_id: string;
  speler_naam: string;
  doelpunten: number;
  aanwezig: boolean;
  wedstrijden: {
    datum: string;
    thuisploeg: string;
    uitploeg: string;
    uitslag: string | null;
    forfait: boolean | null;
    seizoen: string | null;
    type: string | null;
  } | null;
}

interface GespeeldeMatch extends Wedstrijd {
  ultra: number;
  tegen: number;
  opp: string;
  diff: number;
  totaal: number;
  res: 'W' | 'D' | 'L';
  szn: string;
}

const MAANDEN = ['jan', 'feb', 'mrt', 'apr', 'mei', 'jun', 'jul', 'aug', 'sep', 'okt', 'nov', 'dec'];

const tegenstander = (w: { thuisploeg: string; uitploeg: string }) =>
  w.thuisploeg === ONS ? w.uitploeg : w.thuisploeg;

/** Gespeelde, niet-forfait, meetellende wedstrijden met score vanuit ons perspectief. */
const gespeeldeMatchen = (lijst: Wedstrijd[]): GespeeldeMatch[] =>
  lijst
    .filter(w => isGespeeld(w.datum, w.uitslag) && !w.forfait && teltVoorStats(w.type))
    .map(w => {
      const isThuis = w.thuisploeg === ONS;
      const score = scoreVan(w) ?? { thuis: 0, uit: 0 };
      const ultra = isThuis ? score.thuis : score.uit;
      const tegen = isThuis ? score.uit : score.thuis;
      return {
        ...w,
        ultra, tegen,
        opp: tegenstander(w),
        diff: ultra - tegen,
        totaal: ultra + tegen,
        res: (ultra > tegen ? 'W' : ultra === tegen ? 'D' : 'L') as GespeeldeMatch['res'],
        szn: seizoenVanWedstrijd(w),
      };
    })
    .sort((x, y) => x.datum.localeCompare(y.datum));

/** Langste reeks binnen één seizoen (reeksen lopen niet door over seizoenen heen). */
const langsteReeks = (played: GespeeldeMatch[], telt: (m: GespeeldeMatch) => boolean) => {
  let best = { lengte: 0, seizoen: '' };
  let huidig = 0;
  let vorigSeizoen = '';
  for (const m of played) {
    if (m.szn !== vorigSeizoen) huidig = 0;
    vorigSeizoen = m.szn;
    huidig = telt(m) ? huidig + 1 : 0;
    if (huidig > best.lengte) best = { lengte: huidig, seizoen: m.szn };
  }
  return best;
};

export const RecordsPage = () => {
  const { wedstrijden: alleWedstrijden, loading } = useWedstrijden({ alleSeizoenen: true });
  const { seizoen } = useSeizoen();
  const [statsRows, setStatsRows] = useState<StatRij[]>([]);
  const [statsLoading, setStatsLoading] = useState(true);

  useEffect(() => {
    (async () => {
      try {
        setStatsRows(await haalAlleRijen<StatRij>(
          'speler_stats',
          'id, wedstrijd_id, speler_naam, doelpunten, aanwezig, wedstrijden(datum, thuisploeg, uitploeg, uitslag, forfait, seizoen, type)',
        ));
      } catch {
        setStatsRows([]);
      }
      setStatsLoading(false);
    })();
  }, []);

  const wedstrijden = useMemo(
    () => alleWedstrijden.filter(w => seizoenVanWedstrijd(w) === seizoen),
    [alleWedstrijden, seizoen],
  );

  // ---------------- Dit seizoen ----------------
  const records = useMemo<RecordItem[]>(() => {
    const played = gespeeldeMatchen(wedstrijden);
    if (played.length === 0) return [];

    const out: RecordItem[] = [];

    // Grootste overwinning
    const wins = played.filter(m => m.res === 'W');
    if (wins.length) {
      const best = [...wins].sort((x, y) => y.diff - x.diff || y.ultra - x.ultra)[0];
      out.push({ icon: '🏆', label: 'Grootste overwinning', value: `${best.ultra}–${best.tegen}`, detail: `vs ${best.opp} · ${fmtDate(best.datum)}` });
    }

    // Meeste goals in één match
    const meest = [...played].sort((x, y) => y.ultra - x.ultra)[0];
    out.push({ icon: '⚽', label: 'Meeste goals in een match', value: `${meest.ultra}`, detail: `${meest.ultra}–${meest.tegen} vs ${meest.opp} · ${fmtDate(meest.datum)}` });

    // Spektakelmatch (meeste goals totaal)
    const spektakel = [...played].sort((x, y) => y.totaal - x.totaal)[0];
    out.push({ icon: '🎆', label: 'Spektakelmatch', value: `${spektakel.totaal} goals`, detail: `${spektakel.ultra}–${spektakel.tegen} vs ${spektakel.opp} · ${fmtDate(spektakel.datum)}` });

    // Langste ongeslagen reeks + langste winreeks
    out.push({ icon: '🔥', label: 'Langste ongeslagen reeks', value: `${langsteReeks(played, m => m.res !== 'L').lengte} matchen` });
    out.push({ icon: '📈', label: 'Langste winreeks', value: `${langsteReeks(played, m => m.res === 'W').lengte} matchen` });

    // Clean sheets
    const cleanSheets = played.filter(m => m.tegen === 0).length;
    out.push({ icon: '🧤', label: 'Clean sheets', value: `${cleanSheets}`, detail: 'matchen zonder tegengoal' });

    // Productiefste maand (meeste goals)
    const perMaand: Record<string, number> = {};
    played.forEach(m => {
      const key = m.datum.slice(0, 7); // YYYY-MM
      perMaand[key] = (perMaand[key] || 0) + m.ultra;
    });
    const topMaand = Object.entries(perMaand).sort((a, b) => b[1] - a[1])[0];
    if (topMaand) {
      const [y, mm] = topMaand[0].split('-');
      out.push({ icon: '📅', label: 'Productiefste maand', value: `${topMaand[1]} goals`, detail: `${MAANDEN[+mm - 1]} ${y}` });
    }

    return out;
  }, [wedstrijden]);

  // Speler-records uit speler_stats (gespeelde, niet-forfait matchen)
  const spelerRecords = useMemo<RecordItem[]>(() => {
    const sr = statsRows.filter(r =>
      r.wedstrijden &&
      isGespeeld(r.wedstrijden.datum, r.wedstrijden.uitslag) &&
      !r.wedstrijden.forfait &&
      teltVoorStats(r.wedstrijden.type) &&
      seizoenVanWedstrijd({ seizoen: r.wedstrijden.seizoen, datum: r.wedstrijden.datum }) === seizoen,
    );
    if (sr.length === 0) return [];
    const out: RecordItem[] = [];

    // Beste individuele match
    const best = [...sr].filter(r => r.doelpunten > 0).sort((a, b) => b.doelpunten - a.doelpunten)[0];
    if (best && best.wedstrijden) {
      const w = best.wedstrijden;
      out.push({ icon: '⭐', label: 'Beste individuele match', value: `${best.speler_naam} · ${best.doelpunten}`, detail: `vs ${tegenstander(w)} · ${fmtDate(w.datum)}` });
    }

    // Hoogste opkomst
    const perMatch: Record<string, { aanwezig: number; w: NonNullable<StatRij['wedstrijden']> }> = {};
    sr.forEach(r => {
      const e = perMatch[r.wedstrijd_id] || { aanwezig: 0, w: r.wedstrijden! };
      if (r.aanwezig) e.aanwezig += 1;
      perMatch[r.wedstrijd_id] = e;
    });
    const top = Object.values(perMatch).sort((a, b) => b.aanwezig - a.aanwezig)[0];
    if (top) {
      out.push({ icon: '👥', label: 'Hoogste opkomst', value: `${top.aanwezig} spelers`, detail: `vs ${tegenstander(top.w)} · ${fmtDate(top.w.datum)}` });
    }

    return out;
  }, [statsRows, seizoen]);

  // ---------------- All-time ----------------
  const allTime = useMemo(() => {
    const played = gespeeldeMatchen(alleWedstrijden);
    const items: RecordItem[] = [];
    if (played.length === 0) return { items, topschutters: [], seizoenen: 0 };

    const wins = played.filter(m => m.res === 'W');
    if (wins.length) {
      const best = [...wins].sort((x, y) => y.diff - x.diff || y.ultra - x.ultra)[0];
      items.push({ icon: '🏆', label: 'Grootste overwinning ooit', value: `${best.ultra}–${best.tegen}`, detail: `vs ${best.opp} · ${fmtSeizoen(best.szn)}` });
    }

    const meest = [...played].sort((x, y) => y.ultra - x.ultra || y.diff - x.diff)[0];
    items.push({ icon: '⚽', label: 'Meeste goals in een match', value: `${meest.ultra}`, detail: `${meest.ultra}–${meest.tegen} vs ${meest.opp} · ${fmtSeizoen(meest.szn)}` });

    const spektakel = [...played].sort((x, y) => y.totaal - x.totaal)[0];
    items.push({ icon: '🎆', label: 'Spektakelmatch', value: `${spektakel.totaal} goals`, detail: `${spektakel.ultra}–${spektakel.tegen} vs ${spektakel.opp} · ${fmtSeizoen(spektakel.szn)}` });

    const winreeks = langsteReeks(played, m => m.res === 'W');
    items.push({ icon: '📈', label: 'Langste winreeks', value: `${winreeks.lengte} matchen`, detail: fmtSeizoen(winreeks.seizoen) });

    const ongeslagen = langsteReeks(played, m => m.res !== 'L');
    items.push({ icon: '🔥', label: 'Langste ongeslagen reeks', value: `${ongeslagen.lengte} matchen`, detail: fmtSeizoen(ongeslagen.seizoen) });

    // Beste seizoen: hoogste winstpercentage (min. 5 gespeelde matchen)
    const perSeizoen: Record<string, { w: number; d: number; l: number }> = {};
    played.forEach(m => {
      const s = (perSeizoen[m.szn] ||= { w: 0, d: 0, l: 0 });
      if (m.res === 'W') s.w++; else if (m.res === 'D') s.d++; else s.l++;
    });
    const besteSeizoen = Object.entries(perSeizoen)
      .map(([s, r]) => ({ s, ...r, n: r.w + r.d + r.l }))
      .filter(r => r.n >= 5)
      .sort((a, b) => b.w / b.n - a.w / a.n || b.w - a.w)[0];
    if (besteSeizoen) {
      items.push({ icon: '🥇', label: 'Beste seizoen', value: besteSeizoen.s.replace('-', '–'), detail: `${besteSeizoen.w} W · ${besteSeizoen.d} G · ${besteSeizoen.l} V · ${Math.round((besteSeizoen.w / besteSeizoen.n) * 100)}% winst` });
    }

    // Spelersstats: zelfde criterium als de stats-pagina (gespeeld op datum,
    // geen forfait, geen oefenmatch) — zo telt ook 2024-2025 mee, waarvan de
    // uitslagen ontbreken.
    const vandaag = vandaagISO();
    const sr = statsRows.filter(r =>
      r.aanwezig && r.wedstrijden && r.wedstrijden.datum <= vandaag &&
      !r.wedstrijden.forfait && teltVoorStats(r.wedstrijden.type),
    );

    const bestMatch = [...sr].sort((a, b) => b.doelpunten - a.doelpunten)[0];
    if (bestMatch && bestMatch.doelpunten > 0 && bestMatch.wedstrijden) {
      const w = bestMatch.wedstrijden;
      items.push({ icon: '⭐', label: 'Beste individuele match', value: `${bestMatch.speler_naam} · ${bestMatch.doelpunten}`, detail: `vs ${tegenstander(w)} · ${fmtSeizoen(seizoenVanWedstrijd(w))}` });
    }

    const perSpelerSeizoen: Record<string, { naam: string; s: string; g: number }> = {};
    const perSpeler: Record<string, { naam: string; g: number; sel: number; seizoenen: Set<string> }> = {};
    sr.forEach(r => {
      const s = seizoenVanWedstrijd(r.wedstrijden!);
      const k = `${r.speler_naam}|${s}`;
      (perSpelerSeizoen[k] ||= { naam: r.speler_naam, s, g: 0 }).g += r.doelpunten || 0;
      const p = (perSpeler[r.speler_naam] ||= { naam: r.speler_naam, g: 0, sel: 0, seizoenen: new Set() });
      p.g += r.doelpunten || 0;
      p.sel += 1;
      p.seizoenen.add(s);
    });

    const topSeizoen = Object.values(perSpelerSeizoen).sort((a, b) => b.g - a.g)[0];
    if (topSeizoen) {
      items.push({ icon: '👑', label: 'Meeste goals in één seizoen', value: `${topSeizoen.naam} · ${topSeizoen.g}`, detail: fmtSeizoen(topSeizoen.s) });
    }

    const topschutters = Object.values(perSpeler)
      .filter(p => p.g > 0)
      .sort((a, b) => b.g - a.g || a.sel - b.sel)
      .slice(0, 5)
      .map(p => ({ naam: p.naam, goals: p.g, selecties: p.sel, seizoenen: p.seizoenen.size }));

    return { items, topschutters, seizoenen: Object.keys(perSeizoen).length };
  }, [alleWedstrijden, statsRows]);

  const alle = [...records, ...spelerRecords];

  if (loading || statsLoading) {
    return (
      <div className="container" style={{ padding: 'var(--spacing-xl)' }}>
        <div className="animate-pulse">Laden...</div>
      </div>
    );
  }

  return (
    <div className="container" style={{ padding: 'var(--spacing-xl)' }}>
      <motion.div initial={{ opacity: 0, y: 20 }} animate={{ opacity: 1, y: 0 }}>
        <div className="page-header">
          <h1 className="page-title"><Award size={32} /> Records & wist-je-datjes</h1>
          <p className="page-subtitle">De opvallendste cijfers van het seizoen — en aller tijden</p>
        </div>

        <div className="section-head">
          <span className="section-index">01</span>
          <span className="section-title">Seizoen {seizoen.replace('-', '–')}</span>
          <span className="section-rule" />
        </div>

        {alle.length === 0 ? (
          <div style={{ padding: 'var(--spacing-md) 0', color: 'var(--color-text-secondary)', fontFamily: 'var(--font-cond)', textTransform: 'uppercase', letterSpacing: '0.06em' }}>
            Nog te weinig gespeelde wedstrijden voor records.
          </div>
        ) : (
          <RecordLijst items={alle} />
        )}

        {allTime.items.length > 0 && (
          <>
            <div className="section-head">
              <span className="section-index">02</span>
              <span className="section-title">All-time records</span>
              <span className="section-rule" />
            </div>
            <RecordLijst items={allTime.items} />
          </>
        )}

        {allTime.topschutters.length > 0 && (
          <>
            <div className="section-head">
              <span className="section-index">03</span>
              <span className="section-title">Topschutters aller tijden</span>
              <span className="section-rule" />
            </div>
            <div>
              {allTime.topschutters.map((p, i) => (
                <motion.div
                  key={p.naam}
                  initial={{ opacity: 0, y: 12 }}
                  animate={{ opacity: 1, y: 0 }}
                  transition={{ delay: i * 0.04 }}
                  style={{ display: 'flex', alignItems: 'center', gap: 'var(--spacing-md)', padding: 'var(--spacing-sm) 0', borderBottom: '1px solid var(--color-line)' }}
                >
                  <span style={{ fontFamily: 'var(--font-display)', fontWeight: 700, fontSize: '1.4rem', width: '2ch', color: i === 0 ? 'var(--color-primary)' : 'var(--color-text-tertiary)' }}>{i + 1}</span>
                  <div style={{ flex: 1, minWidth: 0 }}>
                    <div style={{ fontFamily: 'var(--font-display)', fontWeight: 700, textTransform: 'uppercase', fontSize: '1.2rem', lineHeight: 1.1, color: 'var(--color-text-primary)' }}>{p.naam}</div>
                    <div style={{ fontFamily: 'var(--font-cond)', fontSize: '0.76rem', color: 'var(--color-text-tertiary)', textTransform: 'uppercase', letterSpacing: '0.06em' }}>
                      {p.seizoenen} {p.seizoenen === 1 ? 'seizoen' : 'seizoenen'} · {p.selecties} matchen
                    </div>
                  </div>
                  <span style={{ fontFamily: 'var(--font-display)', fontWeight: 700, fontSize: 'clamp(1.5rem, 5vw, 2rem)', fontVariantNumeric: 'tabular-nums', color: 'var(--color-text-primary)' }}>{p.goals}</span>
                </motion.div>
              ))}
            </div>
            <p style={{ fontFamily: 'var(--font-cond)', fontSize: '0.72rem', color: 'var(--color-text-tertiary)', textTransform: 'uppercase', letterSpacing: '0.06em', marginTop: 'var(--spacing-md)' }}>
              Over {allTime.seizoenen} seizoenen met uitslagen · oudere seizoenen deels onvolledig
            </p>
          </>
        )}
      </motion.div>
    </div>
  );
};

const RecordLijst = ({ items }: { items: RecordItem[] }) => (
  <div style={{ borderTop: '2px solid var(--color-text-primary)' }}>
    {items.map((r, i) => (
      <motion.div
        key={r.label}
        initial={{ opacity: 0, y: 12 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: i * 0.04 }}
        style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', gap: 'var(--spacing-md)', padding: 'var(--spacing-md) 0', borderBottom: '1px solid var(--color-line)' }}
      >
        <div style={{ minWidth: 0 }}>
          <div className="kicker">{r.label}</div>
          <div style={{ fontFamily: 'var(--font-display)', fontWeight: 700, textTransform: 'uppercase', fontSize: 'clamp(1.35rem, 5vw, 1.9rem)', lineHeight: 1.05, color: 'var(--color-text-primary)' }}>{r.value}</div>
          {r.detail && <div style={{ fontFamily: 'var(--font-cond)', fontSize: '0.76rem', color: 'var(--color-text-tertiary)', textTransform: 'uppercase', letterSpacing: '0.06em', marginTop: '2px' }}>{r.detail}</div>}
        </div>
        <div style={{ fontSize: '1.75rem', flexShrink: 0, opacity: 0.9 }}>{r.icon}</div>
      </motion.div>
    ))}
  </div>
);
