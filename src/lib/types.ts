// Database types
import { HUIDIG_SEIZOEN, puntenVoorWinst } from './seizoen';

// Publieke profielvelden. `email` staat hier bewust NIET in: anon en
// gewone gebruikers hebben geen SELECT-recht op die kolom (zie
// supabase-privacy-columns.sql). Admins krijgen e-mail via
// admin_list_profiles() → AdminProfile.
export interface Profile {
  id: string;
  full_name: string;
  role: 'admin' | 'speler';
  speler_naam?: string;
  rugnummer?: number;
  positie?: string;
  bio?: string;
  created_at: string;
}

// Kolommen die anon/authenticated mogen lezen; gebruik dit i.p.v. select('*'),
// want '*' omvat email en geeft dan "permission denied".
export const PROFILE_COLUMNS =
  'id, full_name, role, speler_naam, rugnummer, positie, bio, created_at';

// Resultaat van de admin-only RPC admin_list_profiles().
export interface AdminProfile {
  id: string;
  full_name: string;
  email: string;
  role: 'admin' | 'speler';
  speler_naam?: string;
  created_at: string;
}

export interface Wedstrijd {
  id: string;
  datum: string;
  tijd: string;
  thuisploeg: string;
  uitploeg: string;
  uitslag: string;
  thuisscore?: number;     // integer score (bron van waarheid); uitslag blijft in sync voor weergave
  uitscore?: number;
  type?: 'competitie' | 'beker' | 'oefenwedstrijd';
  forfait?: boolean;
  owngoals?: number;
  seizoen?: string;        // 'YYYY-YYYY', bv. '2025-2026' (zie lib/seizoen.ts)
  opmerkingen?: string;
  created_at: string;
}

export interface SpelerStat {
  id: string;
  wedstrijd_id: string;
  speler_naam: string;
  aanwezig: boolean;
  doelpunten: number;
  penalty: number;
  corner: number;
  created_at: string;
  wedstrijden?: {
    type?: 'competitie' | 'beker' | 'oefenwedstrijd';
    datum?: string;
    uitslag?: string;
    forfait?: boolean;
    seizoen?: string;
  };
}

// Aggregated stats (from useStats hook)
export interface AggregatedStats {
  speler_naam: string;
  aanwezig: number;
  doelpunten: number;
  penalty: number;
  corner: number;
}

// Form input types
export interface SpelerInput {
  naam: string;
  aanwezig: boolean;
  doelpunten: number;
  penalty: number;
  corner: number;
}

export interface WedstrijdFormData {
  datum: string;
  tijd: string;
  thuisploeg: string;
  uitploeg: string;
  uitslag: string;
  thuisscore?: number;
  uitscore?: number;
  type?: 'competitie' | 'beker' | 'oefenwedstrijd';
  forfait?: boolean;
  owngoals?: number;
  seizoen?: string;        // optioneel; standaard afgeleid uit de datum
  opmerkingen?: string;
  spelers: SpelerInput[];
}

// Player Profile (v2.5)
export interface PlayerProfile {
  speler_naam: string;
  rugnummer?: number;
  positie?: string;
  bio?: string;
  // Gekoppeld account (optioneel)
  profile_id?: string;
  full_name?: string;
}

// Review (v2.5)
export interface Review {
  id: string;
  speler_naam: string;
  score: number; // 1-5
  commentaar?: string;
  reviewer_naam?: string;
  created_at: string;
}

// ip_adres (voor de rate limit van submit_review) is niet leesbaar voor
// anon/authenticated; selecteer dus altijd expliciet deze kolommen.
export const REVIEW_COLUMNS =
  'id, speler_naam, score, commentaar, reviewer_naam, created_at';

// Posities
export const POSITIES = [
  'Keeper',
  'Verdediger',
  'Middenvelder',
  'Aanvaller',
] as const;

export type Positie = typeof POSITIES[number];

// Player names list
export const SPELERS = [
  'Stan',
  'Rette',
  'Wanny',
  'Arne',
  'Emile',
  'Vik',
  'Nicolas',
  'Mats',
  'Brian',
  'Slekke',
  'Didier',
  'Elias',
  'Toby',
  'Pieter',
  'Alexander',
] as const;

export type SpelerNaam = typeof SPELERS[number];

/**
 * Datum van vandaag als 'YYYY-MM-DD' (zelfde formaat als wedstrijd.datum).
 */
export const vandaagISO = (): string => new Date().toISOString().split('T')[0];

/**
 * Een wedstrijd is pas "gespeeld" als hij een uitslag heeft EN de datum niet in
 * de toekomst ligt. Voorkomt dat een (per ongeluk) vooraf ingevulde toekomstige
 * wedstrijd meetelt in uitslagen of statistieken.
 */
export const isGespeeld = (datum?: string | null, uitslag?: string | null): boolean =>
  !!datum && datum <= vandaagISO() && !!uitslag && uitslag !== '-';

/**
 * Telt deze wedstrijd mee voor klassement en seizoensstatistieken?
 * Oefenwedstrijden zijn wel zichtbaar bij de uitslagen, maar tellen niet mee.
 */
export const teltVoorStats = (type?: string | null): boolean => type !== 'oefenwedstrijd';

/**
 * Berekent het aantal punten op basis van de uitslag.
 * Regels: Winst = 2 of 3 punten (afhankelijk van het seizoen — zie
 * puntenVoorWinst), Gelijkspel = 1 punt, Verlies = 0 punten.
 */
export const berekenPunten = (uitslag: string | undefined, seizoen: string = HUIDIG_SEIZOEN): number | null => {
  if (!uitslag || uitslag === '-') return null;
  const parts = uitslag.split('-');
  if (parts.length !== 2) return null;
  const eigen = parseInt(parts[0].trim());
  const tegen = parseInt(parts[1].trim());
  if (isNaN(eigen) || isNaN(tegen)) return null;
  if (eigen > tegen) return puntenVoorWinst(seizoen); // Winst
  if (eigen === tegen) return 1;                       // Gelijkspel
  return 0;                                            // Verlies
};

export interface WedstrijdScore {
  thuis: number;
  uit: number;
}

/**
 * De score van een wedstrijd als twee getallen. Gebruikt de integer-kolommen
 * (bron van waarheid) en valt terug op het parsen van de tekst `uitslag` voor
 * rijen die nog niet gemigreerd zijn. Geeft null bij geen/ongeldige uitslag.
 */
export const scoreVan = (
  w: { thuisscore?: number | null; uitscore?: number | null; uitslag?: string | null },
): WedstrijdScore | null => {
  if (typeof w.thuisscore === 'number' && typeof w.uitscore === 'number') {
    return { thuis: w.thuisscore, uit: w.uitscore };
  }
  if (!w.uitslag || w.uitslag === '-') return null;
  const parts = w.uitslag.split('-');
  if (parts.length !== 2) return null;
  const thuis = parseInt(parts[0].trim());
  const uit = parseInt(parts[1].trim());
  if (isNaN(thuis) || isNaN(uit)) return null;
  return { thuis, uit };
};

/** Bouwt de tekstuele uitslag ('5-3') uit twee scores, voor weergave/opslag. */
export const uitslagVanScore = (thuis: number, uit: number): string => `${thuis}-${uit}`;
