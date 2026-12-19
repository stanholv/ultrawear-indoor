import { supabase } from './supabase';

// Supabase (PostgREST) geeft per verzoek maximaal 1000 rijen terug en kapt de
// rest stil af. Sinds het archief met oude seizoenen zijn er meer spelersregels
// dan dat, dus halen we tabellen die kunnen groeien in pagina's op.
const PAGINA = 1000;

export const haalAlleRijen = async <T>(tabel: string, select: string): Promise<T[]> => {
  const alles: T[] = [];
  for (let van = 0; ; van += PAGINA) {
    const { data, error } = await supabase
      .from(tabel)
      .select(select)
      .order('id')
      .range(van, van + PAGINA - 1);
    if (error) throw error;
    const rijen = (data || []) as unknown as T[];
    alles.push(...rijen);
    if (rijen.length < PAGINA) return alles;
  }
};
