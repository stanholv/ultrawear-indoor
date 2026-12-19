import { useState, useEffect, type CSSProperties } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { motion } from 'framer-motion';
import { ArrowLeft, Star, Edit2, Check, X, Shield, Target, Flag, Calendar, TrendingUp, Award, Clock } from 'lucide-react';
import { toast } from 'sonner';
import { useProfiles, useReviews, useUpdateProfile } from '../hooks/useProfiles';
import { useStats, useSpelerForm, useSpelerMatchGoals, SpelerCarriere } from '../hooks/useStats';
import { useSeizoen } from '../hooks/useSeizoen';
import { useWedstrijden } from '../hooks/useWedstrijden';
import { isGespeeld } from '../lib/types';
import { useAuth } from '../hooks/useAuth';

const StarRating = ({ value, onChange, readonly = false }: {
  value: number;
  onChange?: (v: number) => void;
  readonly?: boolean;
}) => {
  const [hover, setHover] = useState(0);
  return (
    <div style={{ display: 'flex', gap: '4px' }}>
      {[1, 2, 3, 4, 5].map(i => (
        <Star
          key={i}
          size={readonly ? 16 : 28}
          fill={(hover || value) >= i ? '#f59e0b' : 'none'}
          color={(hover || value) >= i ? '#f59e0b' : 'var(--color-text-tertiary)'}
          style={{ cursor: readonly ? 'default' : 'pointer', transition: 'all 0.1s' }}
          onClick={() => !readonly && onChange?.(i)}
          onMouseEnter={() => !readonly && setHover(i)}
          onMouseLeave={() => !readonly && setHover(0)}
        />
      ))}
    </div>
  );
};

// Form indicator: laatste 5 wedstrijden als bolletjes
const FormIndicator = ({ form }: { form: { doelpunten: number; tegenstander: string }[] }) => {
  if (form.length === 0) return null;
  return (
    <div style={{ marginTop: 'var(--spacing-lg)' }}>
      <div className="card">
        <div className="card-header" style={{ marginBottom: 'var(--spacing-sm)' }}>
          <h3 className="card-title" style={{ fontSize: '1rem' }}>
            <TrendingUp size={18} /> Vorm (laatste {form.length} wedstrijden)
          </h3>
        </div>
        <div style={{ display: 'flex', gap: '8px', alignItems: 'flex-end', padding: 'var(--spacing-sm) 0', overflowX: 'auto' }}>
          {[...form].reverse().map((w, i) => {
            const hoogte = Math.max(24, (w.doelpunten + 1) * 20);
            // Tegenstander naam afkappen op mobile
            const kortNaam = w.tegenstander.length > 8 ? w.tegenstander.slice(0, 8) + '…' : w.tegenstander;
            return (
              <div key={i} style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: '4px', flex: '1 0 52px', minWidth: '52px' }}>
                <div style={{
                  fontSize: '0.75rem', fontWeight: '700',
                  color: w.doelpunten > 0 ? 'var(--color-primary)' : 'var(--color-text-tertiary)',
                }}>
                  {w.doelpunten > 0 ? `${w.doelpunten}⚽` : '—'}
                </div>
                <div style={{
                  width: '100%', maxWidth: '44px',
                  height: `${hoogte}px`,
                  background: w.doelpunten > 0 ? 'var(--color-primary)' : 'var(--color-border)',
                  borderRadius: 'var(--radius-sm)',
                  transition: 'height 0.3s ease',
                  minHeight: '12px',
                }} />
                <div style={{ fontSize: '0.6rem', color: 'var(--color-text-tertiary)', textAlign: 'center', wordBreak: 'break-word', lineHeight: 1.2 }}>
                  {kortNaam}
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
};

// Speler-onderscheidingen (badges) — afgeleid uit de bestaande statistieken
const SpelerBadges = ({ stats, spelerNaam, totalPlayed, matchGoals, form }: {
  stats: any[]; spelerNaam: string; totalPlayed: number; matchGoals: number[]; form: { doelpunten: number }[];
}) => {
  const me = stats.find(s => s.speler_naam === spelerNaam);
  if (!me || me.aanwezig === 0) return null;

  const maxGoals = Math.max(...stats.map((s: any) => s.doelpunten), 0);
  const maxCorner = Math.max(...stats.map((s: any) => s.corner), 0);
  const ratios = stats.filter((s: any) => s.aanwezig >= 3).map((s: any) => s.doelpunten / s.aanwezig);
  const maxRatio = ratios.length ? Math.max(...ratios) : 0;
  const myRatio = me.aanwezig > 0 ? me.doelpunten / me.aanwezig : 0;

  const hatTricks = matchGoals.filter(g => g >= 3).length;
  const bestMatch = matchGoals.length ? Math.max(...matchGoals) : 0;

  const badges: { icon: string; label: string; desc: string }[] = [];

  if (me.doelpunten > 0 && me.doelpunten === maxGoals)
    badges.push({ icon: '🥇', label: 'Topscorer', desc: 'Meeste goals van het team' });

  if (me.doelpunten >= 50) badges.push({ icon: '🏆', label: '50+ goals', desc: 'Goudmijlpaal' });
  else if (me.doelpunten >= 25) badges.push({ icon: '🥈', label: '25+ goals', desc: 'Zilvermijlpaal' });
  else if (me.doelpunten >= 10) badges.push({ icon: '🥉', label: '10+ goals', desc: 'Bronsmijlpaal' });

  if (bestMatch >= 5) badges.push({ icon: '✋', label: 'Manita', desc: '5+ goals in één match' });
  if (hatTricks > 0) badges.push({ icon: '🎩', label: hatTricks > 1 ? `${hatTricks}× hat-trick` : 'Hat-trick', desc: '3+ goals in een match' });

  // In vorm: scoorde in de laatste 2 gespeelde matchen
  if (form.length >= 2 && form[0].doelpunten > 0 && form[1].doelpunten > 0)
    badges.push({ icon: '🔥', label: 'In vorm', desc: 'Scoorde in de laatste 2 matchen' });

  if (maxRatio > 0 && me.aanwezig >= 3 && myRatio === maxRatio)
    badges.push({ icon: '🎯', label: 'Scherpschutter', desc: `${myRatio.toFixed(2)} goals/match` });

  if (totalPlayed >= 3 && me.aanwezig >= totalPlayed)
    badges.push({ icon: '🛡️', label: 'IJzeren man', desc: 'Geen enkele match gemist' });
  else if (me.aanwezig >= 10)
    badges.push({ icon: '📋', label: 'Vaste waarde', desc: `${me.aanwezig} matchen gespeeld` });

  if (me.corner > 0 && me.corner === maxCorner)
    badges.push({ icon: '🚩', label: 'Cornerkoning', desc: 'Meeste corners van het team' });

  if (me.penalty >= 3)
    badges.push({ icon: '🅿️', label: 'Penaltyspecialist', desc: `${me.penalty} penaltygoals` });

  // Debutant: nog maar net begonnen
  if (me.aanwezig >= 1 && me.aanwezig <= 2)
    badges.push({ icon: '🆕', label: 'Debutant', desc: 'Eerste matchen gespeeld' });

  const pct = totalPlayed > 0 ? Math.round((me.aanwezig / totalPlayed) * 100) : 0;

  return (
    <div className="card" style={{ marginTop: 'var(--spacing-lg)' }}>
      <div className="card-header" style={{ marginBottom: 'var(--spacing-sm)' }}>
        <h3 className="card-title" style={{ fontSize: '1rem' }}>
          <Award size={18} /> Onderscheidingen
        </h3>
        {totalPlayed > 0 && (
          <span style={{ fontSize: '0.8rem', color: 'var(--color-text-secondary)' }}>{pct}% aanwezig</span>
        )}
      </div>
      {badges.length === 0 ? (
        <div style={{ padding: 'var(--spacing-sm) 0', fontSize: '0.875rem', color: 'var(--color-text-secondary)' }}>
          Nog geen onderscheidingen — speel en scoor om ze te verdienen! 💪
        </div>
      ) : (
        <div style={{ display: 'flex', flexWrap: 'wrap', gap: 'var(--spacing-sm)', padding: 'var(--spacing-sm) 0' }}>
          {badges.map((b, i) => (
            <div key={i} title={b.desc} style={{
              display: 'flex', alignItems: 'center', gap: 'var(--spacing-sm)',
              background: 'var(--color-surface)', borderRadius: 'var(--radius-md)',
              padding: 'var(--spacing-sm) var(--spacing-md)',
              border: '1px solid var(--color-border)',
            }}>
              <span style={{ fontSize: '1.35rem' }}>{b.icon}</span>
              <span style={{ lineHeight: 1.2 }}>
                <span style={{ fontWeight: 700, fontSize: '0.875rem' }}>{b.label}</span>
                <span style={{ display: 'block', fontSize: '0.7rem', color: 'var(--color-text-tertiary)' }}>{b.desc}</span>
              </span>
            </div>
          ))}
        </div>
      )}
    </div>
  );
};

// All-time overzicht: carrièretotalen + uitsplitsing per seizoen
const AllTimeKaart = ({ carriere, plaats, huidigSeizoen }: {
  carriere: SpelerCarriere; plaats: number; huidigSeizoen: string;
}) => {
  const t = carriere.totaal;
  const perMatch = t.aanwezig > 0 ? (t.doelpunten / t.aanwezig).toFixed(2) : '0.00';
  const heeftCorners = carriere.seizoenen.some(s => s.corner > 0);
  const heeftPenalties = carriere.seizoenen.some(s => s.penalty > 0);
  const cel: CSSProperties = { padding: '8px 6px', textAlign: 'right', fontVariantNumeric: 'tabular-nums' };
  const kop: CSSProperties = { ...cel, fontFamily: 'var(--font-cond)', fontSize: '0.7rem', textTransform: 'uppercase', letterSpacing: '0.08em', color: 'var(--color-text-tertiary)', fontWeight: 600 };

  return (
    <div className="card" style={{ marginTop: 'var(--spacing-lg)' }}>
      <div className="card-header" style={{ marginBottom: 'var(--spacing-sm)' }}>
        <h3 className="card-title" style={{ fontSize: '1rem' }}>
          <Clock size={18} /> All-time
        </h3>
        {t.doelpunten > 0 && (
          <span style={{ fontSize: '0.8rem', color: plaats <= 3 ? 'var(--color-primary)' : 'var(--color-text-secondary)', fontWeight: 600 }}>
            #{plaats} topschutter aller tijden
          </span>
        )}
      </div>

      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: 'var(--spacing-sm)', padding: 'var(--spacing-sm) 0 var(--spacing-md)' }}>
        {[
          { label: carriere.seizoenen.length === 1 ? 'Seizoen' : 'Seizoenen', value: carriere.seizoenen.length },
          { label: 'Matchen', value: t.aanwezig },
          { label: 'Goals', value: t.doelpunten, accent: true },
          { label: 'Per match', value: perMatch },
        ].map(item => (
          <div key={item.label}>
            <div className="kicker" style={{ fontSize: '0.65rem' }}>{item.label}</div>
            <div style={{ fontFamily: 'var(--font-display)', fontWeight: 700, fontSize: 'clamp(1.4rem, 6vw, 2rem)', lineHeight: 1.05, color: item.accent ? 'var(--color-primary)' : 'var(--color-text-primary)', fontVariantNumeric: 'tabular-nums' }}>
              {item.value}
            </div>
          </div>
        ))}
      </div>

      <div style={{ overflowX: 'auto' }}>
        <table style={{ width: '100%', borderCollapse: 'collapse', fontSize: '0.9rem' }}>
          <thead>
            <tr style={{ borderBottom: '2px solid var(--color-text-primary)' }}>
              <th style={{ ...kop, textAlign: 'left' }}>Seizoen</th>
              <th style={kop}>Matchen</th>
              <th style={kop}>Goals</th>
              {heeftCorners && <th style={kop}>Corners</th>}
              {heeftPenalties && <th style={kop}>Pen.</th>}
            </tr>
          </thead>
          <tbody>
            {carriere.seizoenen.map(s => {
              const isHuidig = s.seizoen === huidigSeizoen;
              return (
                <tr key={s.seizoen} style={{ borderBottom: '1px solid var(--color-line, var(--color-border))', fontWeight: isHuidig ? 700 : 400 }}>
                  <td style={{ ...cel, textAlign: 'left', fontFamily: 'var(--font-cond)', textTransform: 'uppercase', letterSpacing: '0.04em', color: isHuidig ? 'var(--color-primary)' : 'var(--color-text-primary)' }}>
                    {s.seizoen.replace('-', '–')}
                  </td>
                  <td style={cel}>{s.aanwezig}</td>
                  <td style={{ ...cel, color: s.doelpunten > 0 ? 'var(--color-text-primary)' : 'var(--color-text-tertiary)' }}>{s.doelpunten}</td>
                  {heeftCorners && <td style={cel}>{s.corner}</td>}
                  {heeftPenalties && <td style={cel}>{s.penalty}</td>}
                </tr>
              );
            })}
          </tbody>
        </table>
      </div>
      <div style={{ fontSize: '0.7rem', color: 'var(--color-text-tertiary)', marginTop: 'var(--spacing-sm)' }}>
        Oudere seizoenen zijn deels onvolledig (selecties niet altijd bijgehouden).
      </div>
    </div>
  );
};

export const SpelerProfielPage = () => {
  const { naam } = useParams<{ naam: string }>();
  const navigate = useNavigate();
  const { user, profile: authProfile, refreshProfile } = useAuth();
  const { profiles } = useProfiles();
  const { stats, allTime } = useStats();
  const { seizoen } = useSeizoen();
  const { updateProfile } = useUpdateProfile();

  // De URL bevat de naam in kleine letters; zoek de juiste schrijfwijze op
  // (bv. 'Emile V.'), anders eerste letter als hoofdletter.
  const bekendeNaam = naam
    ? [...stats.map(s => s.speler_naam), ...allTime.map(c => c.speler_naam)]
        .find(n => n.toLowerCase() === naam.toLowerCase())
    : undefined;
  const spelerNaam = bekendeNaam ?? (naam ? naam.charAt(0).toUpperCase() + naam.slice(1) : '');
  const carriereIndex = allTime.findIndex(c => c.speler_naam === spelerNaam);
  const carriere = carriereIndex >= 0 ? allTime[carriereIndex] : undefined;

  const profile = profiles.find((p: any) => p.speler_naam?.toLowerCase() === naam);
  const stat = stats.find((s: any) => s.speler_naam === spelerNaam);

  const isEigenProfiel = authProfile?.speler_naam?.toLowerCase() === naam;
  const isAdmin = authProfile?.role === 'admin';
  const kanBewerken = isEigenProfiel || isAdmin;

  const { reviews, gemiddelde, addReview } = useReviews(spelerNaam);
  const { form } = useSpelerForm(spelerNaam);
  const { wedstrijden } = useWedstrijden();
  const matchGoals = useSpelerMatchGoals(spelerNaam);
  const totalPlayed = wedstrijden.filter(w => isGespeeld(w.datum, w.uitslag) && !w.forfait).length;

  const [editing, setEditing] = useState(false);
  const [editBio, setEditBio] = useState(profile?.bio || '');
  const [editRugnummer, setEditRugnummer] = useState(profile?.rugnummer?.toString() || '');
  const [saving, setSaving] = useState(false);

  const [reviewScore, setReviewScore] = useState(0);
  const [reviewCommentaar, setReviewCommentaar] = useState('');
  const [reviewNaam, setReviewNaam] = useState('');
  const [reviewLoading, setReviewLoading] = useState(false);
  const [reviewOpen, setReviewOpen] = useState(false);

  useEffect(() => {
    if (profile) {
      setEditBio(profile.bio || '');
      setEditRugnummer(profile.rugnummer?.toString() || '');
    }
  }, [profile]);

  const handleSave = async () => {
    if (!profile?.id) return;
    setSaving(true);
    const { success, error } = await updateProfile(profile.id, {
      bio: editBio,
      rugnummer: editRugnummer ? parseInt(editRugnummer) : undefined,
    });
    setSaving(false);
    if (success) {
      toast.success('Profiel opgeslagen!');
      setEditing(false);
      await refreshProfile();
    } else {
      toast.error(error || 'Fout bij opslaan');
    }
  };

  const handleReviewSubmit = async () => {
    if (reviewScore === 0) { toast.error('Geef een score van 1 tot 5 sterren'); return; }
    if (!reviewNaam.trim()) { toast.error('Vul je naam in'); return; }
    setReviewLoading(true);
    const { success, error } = await addReview(reviewScore, reviewCommentaar, reviewNaam);
    setReviewLoading(false);
    if (success) {
      toast.success('Review toegevoegd! ⭐');
      setReviewScore(0); setReviewCommentaar(''); setReviewNaam(''); setReviewOpen(false);
    } else {
      toast.error(error || 'Fout bij toevoegen review');
    }
  };

  return (
    <div className="container" style={{ padding: 'var(--spacing-xl)' }}>
      <style>{`
        @media (min-width: 640px) {
          .speler-stats-grid { grid-template-columns: repeat(4, 1fr) !important; }
        }
      `}</style>
      <motion.div initial={{ opacity: 0, y: 20 }} animate={{ opacity: 1, y: 0 }}>

        {/* Terug knop */}
        <button
          onClick={() => navigate('/spelers')}
          style={{
            display: 'flex', alignItems: 'center', gap: 'var(--spacing-sm)',
            background: 'none', border: 'none', cursor: 'pointer',
            color: 'var(--color-text-secondary)', fontWeight: '600',
            fontSize: '0.875rem', marginBottom: 'var(--spacing-lg)', padding: 0,
          }}
          onMouseEnter={e => (e.currentTarget.style.color = 'var(--color-primary)')}
          onMouseLeave={e => (e.currentTarget.style.color = 'var(--color-text-secondary)')}
        >
          <ArrowLeft size={18} /> Terug naar spelers
        </button>

        {/* Profiel-header: squad card met groot rugnummer */}
        <div style={{ position: 'relative', overflow: 'hidden', background: 'var(--color-secondary)', color: '#fff', padding: 'var(--spacing-lg)', marginBottom: 'var(--spacing-lg)' }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', gap: 'var(--spacing-md)' }}>
            <div style={{ display: 'flex', gap: 'var(--spacing-lg)', alignItems: 'center', flexWrap: 'wrap', flex: 1, minWidth: 0 }}>
              {!editing && (
                <span className="shirt-number" style={{
                  fontSize: 'clamp(3.5rem, 16vw, 6.5rem)',
                  color: profile?.rugnummer ? 'var(--color-primary)' : 'rgba(255,255,255,0.15)',
                  flexShrink: 0,
                }}>
                  {profile?.rugnummer ?? '–'}
                </span>
              )}
              <div style={{ minWidth: 0 }}>
                <h1 style={{
                  fontFamily: 'var(--font-display)', fontWeight: 700, textTransform: 'uppercase',
                  fontSize: 'clamp(1.9rem, 8vw, 3rem)', color: '#fff', margin: 0, lineHeight: 0.95, letterSpacing: '0.01em',
                }}>
                  {spelerNaam}
                </h1>
                {gemiddelde > 0 && (
                  <div style={{ display: 'flex', alignItems: 'center', gap: 'var(--spacing-sm)', marginTop: 'var(--spacing-sm)' }}>
                    <StarRating value={Math.round(gemiddelde)} readonly />
                    <span style={{ color: 'rgba(255,255,255,0.8)', fontFamily: 'var(--font-cond)', fontSize: '0.85rem' }}>
                      {gemiddelde} / 5 ({reviews.length} reviews)
                    </span>
                  </div>
                )}
              </div>
            </div>

            {kanBewerken && !editing && (
              <button
                onClick={() => setEditing(true)}
                style={{
                  display: 'flex', alignItems: 'center', gap: 'var(--spacing-sm)',
                  background: 'rgba(255,255,255,0.2)', color: 'white',
                  border: '2px solid rgba(255,255,255,0.6)',
                  borderRadius: 'var(--radius-md)',
                  padding: 'var(--spacing-sm) var(--spacing-lg)',
                  cursor: 'pointer', fontWeight: '600', fontSize: '0.9rem',
                  transition: 'all var(--transition-fast)',
                }}
                onMouseEnter={e => (e.currentTarget.style.background = 'rgba(255,255,255,0.35)')}
                onMouseLeave={e => (e.currentTarget.style.background = 'rgba(255,255,255,0.2)')}
              >
                <Edit2 size={16} /> Bewerken
              </button>
            )}
          </div>

          {/* Bewerkingsformulier */}
          {editing && (
            <motion.div
              initial={{ opacity: 0, height: 0 }}
              animate={{ opacity: 1, height: 'auto' }}
              style={{ marginTop: 'var(--spacing-lg)', background: 'rgba(255,255,255,0.1)', borderRadius: 'var(--radius-md)', padding: 'var(--spacing-lg)' }}
            >
              <div style={{ marginBottom: 'var(--spacing-md)' }}>
                <label className="form-label" style={{ color: 'rgba(255,255,255,0.8)' }}>Rugnummer</label>
                <input
                  type="number"
                  className="form-input"
                  value={editRugnummer}
                  onChange={e => setEditRugnummer(e.target.value)}
                  placeholder="bijv. 9"
                  min="1" max="99"
                  style={{ maxWidth: '120px' }}
                />
              </div>
              <div className="form-group" style={{ marginBottom: 'var(--spacing-md)' }}>
                <label className="form-label" style={{ color: 'rgba(255,255,255,0.8)' }}>Bio</label>
                <textarea
                  className="form-input"
                  value={editBio}
                  onChange={e => setEditBio(e.target.value)}
                  placeholder="Vertel iets over jezelf..."
                  rows={3}
                  maxLength={300}
                  style={{ resize: 'vertical' }}
                />
                <div style={{ fontSize: '0.75rem', color: 'rgba(255,255,255,0.5)', textAlign: 'right' }}>{editBio.length}/300</div>
              </div>
              <div style={{ display: 'flex', gap: 'var(--spacing-sm)' }}>
                <button onClick={handleSave} disabled={saving} style={{
                  display: 'flex', alignItems: 'center', gap: 'var(--spacing-sm)',
                  background: 'white', color: 'var(--color-primary)',
                  border: 'none', borderRadius: 'var(--radius-md)',
                  padding: 'var(--spacing-sm) var(--spacing-lg)',
                  cursor: 'pointer', fontWeight: '700',
                }}>
                  <Check size={16} /> {saving ? 'Opslaan...' : 'Opslaan'}
                </button>
                <button onClick={() => setEditing(false)} style={{
                  display: 'flex', alignItems: 'center', gap: 'var(--spacing-sm)',
                  background: 'rgba(255,255,255,0.15)', color: 'white',
                  border: '1px solid rgba(255,255,255,0.4)', borderRadius: 'var(--radius-md)',
                  padding: 'var(--spacing-sm) var(--spacing-lg)',
                  cursor: 'pointer', fontWeight: '600',
                }}>
                  <X size={16} /> Annuleren
                </button>
              </div>
            </motion.div>
          )}

          {!editing && profile?.bio && (
            <p style={{ color: 'rgba(255,255,255,0.85)', marginTop: 'var(--spacing-lg)', fontSize: '1rem', lineHeight: 1.6 }}>
              {profile.bio}
            </p>
          )}
          {!editing && !profile && (
            <p style={{ color: 'rgba(255,255,255,0.5)', marginTop: 'var(--spacing-md)', fontStyle: 'italic' }}>
              Dit profiel is nog niet ingevuld.
            </p>
          )}
        </div>

        {/* Statistieken */}
        {stat && (
          <div style={{
            display: 'grid',
            gridTemplateColumns: 'repeat(2, 1fr)',
            gap: 'var(--spacing-md)',
            marginBottom: 'var(--spacing-lg)',
          }}
          className="speler-stats-grid"
          >
            {[
              { label: 'Wedstrijden', value: stat.aanwezig, icon: <Calendar size={24} />, kleur: 'var(--color-text-primary)' },
              { label: 'Doelpunten', value: stat.doelpunten, icon: <Target size={24} />, kleur: 'var(--color-primary)' },
              { label: 'Corners', value: stat.corner, icon: <Flag size={24} />, kleur: 'var(--color-text-primary)' },
              { label: 'Penalties', value: stat.penalty, icon: <Shield size={24} />, kleur: 'var(--color-text-primary)' },
            ].map((item, i) => (
              <motion.div key={item.label} className="stat-card" initial={{ opacity: 0, y: 20 }} animate={{ opacity: 1, y: 0 }} transition={{ delay: i * 0.08 }}>
                <div className="stat-card-header">
                  <div>
                    <div className="stat-label">{item.label}</div>
                    <div className="stat-value" style={{ color: item.kleur }}>{item.value}</div>
                  </div>
                  <div className="stat-icon" style={{ color: item.kleur }}>{item.icon}</div>
                </div>
              </motion.div>
            ))}
          </div>
        )}

        {/* Form indicator */}
        <FormIndicator form={form} />

        {/* Beste seizoen prestatie */}
        {stat && <SpelerBadges stats={stats} spelerNaam={spelerNaam} totalPlayed={totalPlayed} matchGoals={matchGoals} form={form} />}

        {/* All-time: carrière over alle seizoenen */}
        {carriere && <AllTimeKaart carriere={carriere} plaats={carriereIndex + 1} huidigSeizoen={seizoen} />}

        {/* Reviews sectie */}
        <div className="card" style={{ marginTop: 'var(--spacing-lg)' }}>
          <div className="card-header" style={{ flexWrap: 'wrap', gap: 'var(--spacing-sm)' }}>
            <h2 className="card-title" style={{ flex: '1 1 auto' }}>
              <Star size={24} /> Reviews
              {gemiddelde > 0 && (
                <span style={{ fontSize: '1rem', fontWeight: '400', color: 'var(--color-text-secondary)', marginLeft: 'var(--spacing-sm)' }}>
                  — gemiddeld {gemiddelde} ⭐
                </span>
              )}
            </h2>
            <button
              onClick={() => setReviewOpen(!reviewOpen)}
              className="btn btn-primary"
              style={{ fontSize: '0.875rem', flexShrink: 0 }}
            >
              {reviewOpen ? 'Annuleren' : '+ Review schrijven'}
            </button>
          </div>

          {reviewOpen && (
            <motion.div
              initial={{ opacity: 0, height: 0 }}
              animate={{ opacity: 1, height: 'auto' }}
              style={{ padding: 'var(--spacing-lg)', borderBottom: '1px solid var(--color-border)', background: 'var(--color-surface)' }}
            >
              <div style={{ marginBottom: 'var(--spacing-md)' }}>
                <label className="form-label">Jouw beoordeling *</label>
                <StarRating value={reviewScore} onChange={setReviewScore} />
              </div>
              <div className="form-group" style={{ marginBottom: 'var(--spacing-md)' }}>
                <label className="form-label">Jouw naam *</label>
                <input
                  type="text"
                  className="form-input"
                  value={reviewNaam}
                  onChange={e => setReviewNaam(e.target.value)}
                  placeholder="Bijv. Jan"
                  maxLength={50}
                />
              </div>
              <div className="form-group" style={{ marginBottom: 'var(--spacing-md)' }}>
                <label className="form-label">Commentaar (optioneel)</label>
                <textarea
                  className="form-input"
                  value={reviewCommentaar}
                  onChange={e => setReviewCommentaar(e.target.value)}
                  placeholder="Wat vind je van deze speler?"
                  rows={2}
                  maxLength={200}
                  style={{ resize: 'none' }}
                />
                <div style={{ fontSize: '0.75rem', color: 'var(--color-text-tertiary)', textAlign: 'right' }}>{reviewCommentaar.length}/200</div>
              </div>
              <button onClick={handleReviewSubmit} disabled={reviewLoading || reviewScore === 0} className="btn btn-primary">
                {reviewLoading ? 'Opslaan...' : 'Review Opslaan'}
              </button>
            </motion.div>
          )}

          {reviews.length === 0 ? (
            <div style={{ padding: 'var(--spacing-xl)', textAlign: 'center', color: 'var(--color-text-secondary)' }}>
              Nog geen reviews. Wees de eerste!
            </div>
          ) : (
            <div>
              {reviews.map((review: any, i: number) => (
                <motion.div
                  key={review.id}
                  initial={{ opacity: 0, x: -20 }}
                  animate={{ opacity: 1, x: 0 }}
                  transition={{ delay: i * 0.05 }}
                  style={{
                    padding: 'var(--spacing-md) var(--spacing-lg)',
                    borderBottom: i < reviews.length - 1 ? '1px solid var(--color-border)' : 'none',
                  }}
                >
                  <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '4px' }}>
                    <div style={{ display: 'flex', alignItems: 'center', gap: 'var(--spacing-sm)' }}>
                      <StarRating value={review.score} readonly />
                      <span style={{ fontWeight: '600', fontSize: '0.875rem' }}>{review.reviewer_naam || 'Anoniem'}</span>
                    </div>
                    <span style={{ fontSize: '0.75rem', color: 'var(--color-text-tertiary)' }}>
                      {new Date(review.created_at).toLocaleDateString('nl-BE', { day: 'numeric', month: 'short', year: 'numeric' })}
                    </span>
                  </div>
                  {review.commentaar && (
                    <p style={{ margin: 0, fontSize: '0.875rem', color: 'var(--color-text-secondary)', paddingLeft: '4px' }}>
                      {review.commentaar}
                    </p>
                  )}
                </motion.div>
              ))}
            </div>
          )}
        </div>

      </motion.div>
    </div>
  );
};
