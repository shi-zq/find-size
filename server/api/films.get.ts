import { createClient } from '@supabase/supabase-js';
import { defineEventHandler } from 'h3';

const SUPABASE_URL = process.env.SUPABASE_URL || 'https://rmqjvecrjqgvwkptvqcm.supabase.co';
const SUPABASE_KEY = process.env.SUPABASE_KEY || 'sb_publishable_HzheKmuHATdVfvEyYxF_pQ_2NMO0PWg';

const supabase = createClient(SUPABASE_URL, SUPABASE_KEY);

export default defineEventHandler(async (event) => {
  try {
    // 1. Query phone table
    const { data: phones, error: phoneErr } = await supabase
      .from('phone')
      .select('*')
      .order('id', { ascending: true });

    if (phoneErr) {
      throw phoneErr;
    }

    // 2. Query screen table
    const { data: screens, error: screenErr } = await supabase
      .from('screen')
      .select('*');

    if (screenErr) {
      throw screenErr;
    }

    // 3. Query associate table
    const { data: associates, error: assocErr } = await supabase
      .from('associate')
      .select('*');

    if (assocErr) {
      throw assocErr;
    }

    // Build lookup maps
    const screensMap = new Map<number, any>();
    screens?.forEach(s => {
      screensMap.set(s.phone_id, s);
    });

    const phonesMap = new Map<number, any>();
    phones?.forEach(p => {
      let fullName = `${p.brand}`;
      if (p.series && p.series !== '--') fullName += ` ${p.series}`;
      fullName += ` ${p.model}`;
      if (p.variant && p.variant !== '--') fullName += ` ${p.variant}`;

      const s = screensMap.get(p.id);

      phonesMap.set(p.id, {
        id: p.id,
        brand: p.brand,
        series: p.series,
        model: p.model,
        variant: p.variant,
        fullName: fullName,
        screen: s ? {
          width: s.width,
          height: s.height,
          type: s.type,
          typeName: s.type
        } : null,
        compatibles: []
      });
    });

    // Populate compatibles
    associates?.forEach(a => {
      const p = phonesMap.get(a.phone_id);
      const c = phonesMap.get(a.compatible_phone_id);
      if (p && c) {
        p.compatibles.push({
          id: c.id,
          brand: c.brand,
          series: c.series,
          model: c.model,
          variant: c.variant,
          fullName: c.fullName
        });
      }
    });

    return Array.from(phonesMap.values());
  } catch (err: any) {
    console.error('Supabase fetch error:', err);
    return { error: err.message || 'Failed to fetch from Supabase' };
  }
});
