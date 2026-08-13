import { createClient } from '@supabase/supabase-js';
import { defineEventHandler } from 'h3';

// 从环境变量中读取 Supabase URL 与 Key（密钥仅保存在本地 .env 文件中，不提交到 GitHub）
const SUPABASE_URL = process.env.SUPABASE_URL || '';
const SUPABASE_KEY = process.env.SUPABASE_KEY || '';

const supabase = createClient(SUPABASE_URL, SUPABASE_KEY);

export default defineEventHandler(async (event) => {
  try {
    // 步骤 1：从 Supabase 顺序拉取手机表 (phone)、屏幕表 (screen)、关联表 (associate)
    const { data: phones, error: phoneErr } = await supabase
      .from('phone')
      .select('*')
      .order('id', { ascending: true });

    if (phoneErr) throw phoneErr;

    const { data: screens, error: screenErr } = await supabase
      .from('screen')
      .select('*');

    if (screenErr) throw screenErr;

    const { data: associates, error: assocErr } = await supabase
      .from('associate')
      .select('*');

    if (assocErr) throw assocErr;

    // 步骤 2：建立屏幕规格快速查找 Map
    const screensMap = new Map<number, any>();
    screens?.forEach(s => {
      screensMap.set(s.phone_id, s);
    });

    // 步骤 3：收集所有被关联的从属型号 (compatible_phone_id) 集合
    const phonesMap = new Map<number, any>();
    const associatedPhoneIds = new Set<number>();

    associates?.forEach(a => {
      associatedPhoneIds.add(a.compatible_phone_id);
    });

    // 步骤 4：构建基础手机记录字典，并标注是否为主膜实体 (isPrimary)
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
        // 若没有作为 compatible_phone_id 出现，则认为该条记录是实体主膜 (nome)
        isPrimary: !associatedPhoneIds.has(p.id),
        primaryFilmId: p.id,
        primaryFilmName: fullName,
        screen: s ? {
          width: s.width,
          height: s.height,
          type: s.type,
          typeName: s.type
        } : null,
        compatibles: []
      });
    });

    // 步骤 5：处理通用关系，将从属型号反向关联至主膜，并同步主膜的通用型号列表
    associates?.forEach(a => {
      const p = phonesMap.get(a.phone_id);
      const c = phonesMap.get(a.compatible_phone_id);
      if (p && c) {
        c.isPrimary = false;
        c.primaryFilmId = p.id;
        c.primaryFilmName = p.fullName;
        // 如果从属型号缺失屏幕数据，自动补全主膜的屏幕尺寸
        if (!c.screen && p.screen) {
          c.screen = { ...p.screen };
        }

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

    // 步骤 6：为主膜实体构建包含自身与所有通用型号的完整列表 (allModels)
    phonesMap.forEach(p => {
      if (p.isPrimary) {
        p.allModels = [
          {
            id: p.id,
            brand: p.brand,
            series: p.series,
            model: p.model,
            variant: p.variant,
            fullName: p.fullName
          },
          ...p.compatibles
        ];
      }
    });

    return Array.from(phonesMap.values());
  } catch (err: any) {
    console.error('Supabase fetch error:', err);
    return { error: err.message || 'Failed to fetch from Supabase' };
  }
});


