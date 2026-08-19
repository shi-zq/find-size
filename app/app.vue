<template>
  <div class="app-container">
    <!-- Header -->
    <header class="app-header">
      <div class="header-top">
        <!-- Top Mode Switcher Nav -->
        <nav class="mode-nav">
          <button 
            :class="['nav-tab', { active: currentMode === 'size' }]" 
            @click="switchMode('size')"
          >
            按尺寸查找 (Search by Size)
          </button>
          <button 
            :class="['nav-tab', { active: currentMode === 'model' }]" 
            @click="switchMode('model')"
          >
            按型号查找 (Search by Model)
          </button>
        </nav>
      </div>

      <div class="header-content">
        <p class="subtitle">Measuread By Fabio</p>
      </div>
    </header>

    <!-- Main Content -->
    <main class="main-content">
      
      <!-- MODE 1: SEARCH BY SIZE (DEFAULT / HOME) -->
      <section v-if="currentMode === 'size'" class="filter-card">
        <div class="card-title">
          <div class="title-group">
            <span class="step-num">1</span>
            <h2>输入手机膜尺寸 (mm)</h2>
          </div>
          <button v-if="hasActiveSizeFilter" class="btn-reset" @click="resetSizeFilters">
            清空尺寸
          </button>
        </div>

        <div class="size-inputs-grid">
          <!-- Height Input (mm) -->
          <div class="form-group">
            <label for="height-input" class="field-label">膜高度 (mm)：</label>
            <input 
              id="height-input"
              v-model.number="inputHeight"
              type="number" 
              inputmode="numeric"
              pattern="[0-9]*"
              placeholder="例如：158" 
              class="senior-input"
            />
            <span class="tolerance-tip">允许 -2mm 偏小容差 (不可大于手机，匹配：{{ heightRangeText }})</span>
          </div>

          <!-- Width Input (mm) -->
          <div class="form-group">
            <label for="width-input" class="field-label">膜宽度 (mm)：</label>
            <input 
              id="width-input"
              v-model.number="inputWidth"
              type="number" 
              inputmode="numeric"
              pattern="[0-9]*"
              placeholder="例如：74" 
              class="senior-input"
            />
            <span class="tolerance-tip">允许 -1mm 偏小容差 (不可大于手机，匹配：{{ widthRangeText }})</span>
          </div>

          <!-- Screen Type Filter (Optional) -->
          <div class="form-group">
            <label for="type-select" class="field-label">屏幕打孔类型 (可选)：</label>
            <select id="type-select" v-model="selectedType" class="senior-select">
              <option value="">-- 全部类型 --</option>
              <option value="水滴屏">水滴屏</option>
              <option value="全面屏">全面屏</option>
              <option value="中打孔">中打孔</option>
              <option value="左打孔">左打孔</option>
              <option value="右打孔">右打孔</option>
            </select>
          </div>
        </div>
      </section>

      <!-- MODE 2: SEARCH BY MODEL -->
      <section v-else class="filter-card">
        <div class="card-title">
          <div class="title-group">
            <span class="step-num">1</span>
            <h2>按顺序挑选手机型号</h2>
          </div>
          <button v-if="hasActiveModelFilter" class="btn-reset" @click="resetModelFilters">
            清空重选
          </button>
        </div>

        <!-- Cascade Dropdowns Grid (4 Steps) -->
        <div class="cascade-grid">
          <!-- 1. Brand Select -->
          <div class="form-group">
            <label for="brand-select" class="field-label">1. 手机品牌：</label>
            <select 
              id="brand-select"
              v-model="selectedBrand" 
              class="senior-select"
              @change="onBrandChange"
            >
              <option value="">-- 全部品牌 --</option>
              <option v-for="brand in brandOptions" :key="brand" :value="brand">
                {{ brand }}
              </option>
            </select>
          </div>

          <!-- 2. Series Select -->
          <div class="form-group">
            <label for="series-select" class="field-label">2. 手机系列：</label>
            <select 
              id="series-select"
              v-model="selectedSeries" 
              class="senior-select"
              :disabled="!selectedBrand && seriesOptions.length === 0"
              @change="onSeriesChange"
            >
              <option value="">-- 全部系列 --</option>
              <option v-for="s in seriesOptions" :key="s" :value="s">
                {{ s }}
              </option>
            </select>
          </div>

          <!-- 3. Model Select -->
          <div class="form-group">
            <label for="model-select" class="field-label">3. 手机型号：</label>
            <select 
              id="model-select"
              v-model="selectedModel" 
              class="senior-select"
              :disabled="!selectedSeries && modelOptions.length === 0"
              @change="onModelChange"
            >
              <option value="">-- 全部型号 --</option>
              <option v-for="m in modelOptions" :key="m" :value="m">
                {{ m }}
              </option>
            </select>
          </div>

          <!-- 4. Variant Select -->
          <div class="form-group">
            <label for="variant-select" class="field-label">4. 版本/变体：</label>
            <select 
              id="variant-select"
              v-model="selectedVariant" 
              class="senior-select"
              :disabled="!selectedModel && variantOptions.length === 0"
            >
              <option value="">-- 全部版本 --</option>
              <option v-for="v in variantOptions" :key="v" :value="v">
                {{ v }}
              </option>
            </select>
          </div>
        </div>
      </section>

      <!-- Results Header & Card List -->
      <section class="results-section">
        <div class="results-header">
          <div class="results-count">
            <span class="step-num">2</span>
            <h2>匹配结果清单 (<span class="highlight-count">{{ filteredList.length }}</span> 款)</h2>
          </div>
        </div>

        <!-- Empty State -->
        <div v-if="filteredList.length === 0" class="empty-state">
          <h3>没有找到匹配的手机尺寸或型号</h3>
          <p>请尝试修改输入的毫米尺寸或清空筛选条件重新查找。</p>
          <button class="btn-reset-large" @click="resetCurrentFilters">重置所有筛选</button>
        </div>

        <!-- Senior Big Cards List -->
        <div v-else class="cards-grid">
          <div v-for="item in filteredList" :key="item.id" class="film-card">
            <div class="card-header">
              <div class="brand-badge">{{ item.brand }}</div>
              <h3 class="phone-name">{{ getModelTitle(item) }}</h3>
            </div>

            <!-- Screen Dimension Core Box -->
            <div class="screen-box">
              <div class="dim-main">
                <span class="dim-label">尺寸规格：</span>
                <span class="dim-val">{{ item.screen ? `${item.screen.height} × ${item.screen.width} mm` : '未知' }}</span>
              </div>
              <div class="type-pill" :class="getTypeClass(item.screen?.type)">
                {{ item.screen?.typeName || '标准膜' }}
              </div>
            </div>

            <!-- Specifications Grid -->
            <div class="spec-grid">
              <div class="spec-item">
                <span class="label">品牌:</span>
                <span class="val">{{ item.brand }}</span>
              </div>
              <div class="spec-item">
                <span class="label">系列:</span>
                <span class="val">{{ item.series }}</span>
              </div>
              <div class="spec-item">
                <span class="label">型号:</span>
                <span class="val bold">{{ item.model }}</span>
              </div>
              <div class="spec-item">
                <span class="label">版本:</span>
                <span class="val">{{ item.variant }}</span>
              </div>
              <div class="spec-item">
                <span class="label">高度:</span>
                <span class="val high">{{ item.screen?.height }} mm</span>
              </div>
              <div class="spec-item">
                <span class="label">宽度:</span>
                <span class="val high">{{ item.screen?.width }} mm</span>
              </div>
            </div>

            <!-- Compatible Models Tags -->
            <div class="compat-section">
              <div class="compat-title">
                共同可使用的通用手机型号 (全共用 {{ item.allModels ? item.allModels.length : (item.compatibles.length + 1) }} 款)：
              </div>
              <div class="compat-tags">
                <!-- Primary Model itself -->
                <span 
                  class="compat-tag primary-tag"
                  :class="{ 'target-highlight': item.matchedQueryModel === item.fullName }"
                >
                  {{ item.fullName }} (主膜)
                </span>
                <!-- Compatible Models -->
                <span 
                  v-for="c in item.compatibles" 
                  :key="c.id" 
                  class="compat-tag"
                  :class="{ 'target-highlight': item.matchedQueryModel === c.fullName }"
                >
                  {{ c.fullName }}
                </span>
              </div>
            </div>
          </div>
        </div>
      </section>
    </main>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue';

// 原始数据库数据（来自 /api/films）
const rawData = ref([]);
// 当前查找模式：'size' (按尺寸查找) | 'model' (按型号查找)
const currentMode = ref('size'); 

// 模式 1：按尺寸查找的响应式状态
const inputHeight = ref(null);
const inputWidth = ref(null);
const selectedType = ref('');

// 模式 2：按型号查找的级联选择状态
const selectedBrand = ref('');
const selectedSeries = ref('');
const selectedModel = ref('');
const selectedVariant = ref('');

// 组件挂载时拉取 API 数据
onMounted(async () => {
  try {
    const res = await fetch('/api/films');
    if (res.ok) {
      const data = await res.json();
      if (Array.isArray(data)) {
        rawData.value = data;
      } else {
        console.error('API returned non-array:', data);
        rawData.value = [];
      }
    }
  } catch (err) {
    console.error('Failed to fetch /api/films:', err);
    rawData.value = [];
  }
});

// 切换查找模式 (按尺寸 / 按型号)
function switchMode(mode) {
  currentMode.value = mode;
}

// 映射屏幕类型至 CSS 徽章样式
function getTypeClass(typeStr) {
  if (!typeStr) return 'type-notch';
  if (typeStr.includes('全面屏')) return 'type-full';
  if (typeStr.includes('水滴屏')) return 'type-notch';
  if (typeStr.includes('中打孔')) return 'type-center';
  if (typeStr.includes('左打孔')) return 'type-left';
  if (typeStr.includes('右打孔')) return 'type-right';
  return 'type-notch';
}

// 获取除去品牌后的型号标题 (避免在卡片头部与品牌徽章重复)
function getModelTitle(item) {
  if (!item) return '';
  const parts = [];
  if (item.series && item.series !== '--') {
    parts.push(item.series);
  }
  if (item.model) {
    parts.push(item.model);
  }
  if (item.variant && item.variant !== '--') {
    parts.push(item.variant);
  }
  const title = parts.join(' ').trim();
  return title || item.model || item.fullName || '';
}

// 高度容差提示文本 (-2mm ~ 0mm)
const heightRangeText = computed(() => {
  if (inputHeight.value !== null && inputHeight.value !== '' && !isNaN(inputHeight.value)) {
    const h = Number(inputHeight.value);
    return `${h - 2} ~ ${h} mm`;
  }
  return '输入高度后显示范畴';
});

// 宽度容差提示文本 (-1mm ~ 0mm)
const widthRangeText = computed(() => {
  if (inputWidth.value !== null && inputWidth.value !== '' && !isNaN(inputWidth.value)) {
    const w = Number(inputWidth.value);
    return `${w - 1} ~ ${w} mm`;
  }
  return '输入宽度后显示范畴';
});

// 尺寸筛选激活状态判断
const hasActiveSizeFilter = computed(() => {
  return (inputHeight.value !== null && inputHeight.value !== '') || 
         (inputWidth.value !== null && inputWidth.value !== '') || 
         selectedType.value !== '';
});

// 重置尺寸筛选
const resetSizeFilters = () => {
  inputHeight.value = null;
  inputWidth.value = null;
  selectedType.value = '';
};

// 型号筛选激活状态判断
const hasActiveModelFilter = computed(() => {
  return selectedBrand.value || selectedSeries.value || selectedModel.value || selectedVariant.value;
});

// 重置型号筛选
const resetModelFilters = () => {
  selectedBrand.value = '';
  selectedSeries.value = '';
  selectedModel.value = '';
  selectedVariant.value = '';
};

// 重置当前生效的筛选条件
const resetCurrentFilters = () => {
  if (currentMode.value === 'size') {
    resetSizeFilters();
  } else {
    resetModelFilters();
  }
};

// 型号级联 1：品牌下拉选项
const brandOptions = computed(() => {
  const brands = new Set();
  rawData.value.forEach(item => {
    if (item.brand) brands.add(item.brand);
  });
  return Array.from(brands).sort();
});

// 型号级联 2：系列下拉选项 (受选定品牌联动)
const seriesOptions = computed(() => {
  const seriesSet = new Set();
  rawData.value.forEach(item => {
    if (!selectedBrand.value || item.brand === selectedBrand.value) {
      if (item.series) seriesSet.add(item.series);
    }
  });
  return Array.from(seriesSet).sort();
});

// 型号级联 3：型号下拉选项 (受选定品牌与系列联动)
const modelOptions = computed(() => {
  const modelSet = new Set();
  rawData.value.forEach(item => {
    const matchBrand = !selectedBrand.value || item.brand === selectedBrand.value;
    const matchSeries = !selectedSeries.value || item.series === selectedSeries.value;
    if (matchBrand && matchSeries) {
      if (item.model) modelSet.add(item.model);
    }
  });
  return Array.from(modelSet).sort();
});

// 型号级联 4：版本下拉选项 (受选定品牌、系列与型号联动)
const variantOptions = computed(() => {
  const variantSet = new Set();
  rawData.value.forEach(item => {
    const matchBrand = !selectedBrand.value || item.brand === selectedBrand.value;
    const matchSeries = !selectedSeries.value || item.series === selectedSeries.value;
    const matchModel = !selectedModel.value || item.model === selectedModel.value;
    if (matchBrand && matchSeries && matchModel) {
      if (item.variant) variantSet.add(item.variant);
    }
  });
  return Array.from(variantSet).sort();
});

// 级联拉框重置回调
const onBrandChange = () => {
  selectedSeries.value = '';
  selectedModel.value = '';
  selectedVariant.value = '';
};

const onSeriesChange = () => {
  selectedModel.value = '';
  selectedVariant.value = '';
};

const onModelChange = () => {
  selectedVariant.value = '';
};

// 核心匹配计算属性：根据尺寸或型号算出展示列表
const filteredList = computed(() => {
  if (currentMode.value === 'size') {
    const hasH = inputHeight.value !== null && inputHeight.value !== '' && !isNaN(inputHeight.value);
    const hasW = inputWidth.value !== null && inputWidth.value !== '' && !isNaN(inputWidth.value);
    const hVal = hasH ? Number(inputHeight.value) : null;
    const wVal = hasW ? Number(inputWidth.value) : null;

    // 1. 过滤：按尺寸查找，仅展示主膜实体 (isPrimary === true)，防止同一尺寸展示重复卡片
    const list = rawData.value.filter(item => {
      if (!item.isPrimary) return false;

      // 允许高度 -2mm ~ 0mm 偏小容差（绝对不可大于手机上限）
      if (hVal !== null) {
        if (!item.screen || item.screen.height < hVal - 2 || item.screen.height > hVal) {
          return false;
        }
      }
      // 允许宽度 -1mm ~ 0mm 偏小容差（绝对不可大于手机上限）
      if (wVal !== null) {
        if (!item.screen || item.screen.width < wVal - 1 || item.screen.width > wVal) {
          return false;
        }
      }
      // 校验屏幕打孔类型
      if (selectedType.value) {
        if (!item.screen || !item.screen.type || !item.screen.type.includes(selectedType.value)) return false;
      }
      return true;
    }).map(item => ({
      ...item,
      matchedQueryModel: null
    }));

    // 2. 排序：按误差从小到大排序 (0误差完美匹配优先排在最前)
    if (hasH || hasW) {
      list.sort((a, b) => {
        const aH = a.screen ? a.screen.height : 0;
        const aW = a.screen ? a.screen.width : 0;
        const bH = b.screen ? b.screen.height : 0;
        const bW = b.screen ? b.screen.width : 0;

        const aDiffH = hasH ? Math.abs(aH - hVal) : 0;
        const aDiffW = hasW ? Math.abs(aW - wVal) : 0;
        const bDiffH = hasH ? Math.abs(bH - hVal) : 0;
        const bDiffW = hasW ? Math.abs(bW - wVal) : 0;

        const aTotalDiff = aDiffH + aDiffW;
        const bTotalDiff = bDiffH + bDiffW;

        // 优先比较总误差 (高度差 + 宽度差)
        if (aTotalDiff !== bTotalDiff) {
          return aTotalDiff - bTotalDiff;
        }
        // 若总误差相同，宽度容差更严格 (0~-1mm)，优先比较宽度误差
        if (aDiffW !== bDiffW) {
          return aDiffW - bDiffW;
        }
        // 比较高度误差
        if (aDiffH !== bDiffH) {
          return aDiffH - bDiffH;
        }
        return (a.id || 0) - (b.id || 0);
      });
    }

    return list;
  } else {
    // 按型号查找：遍历主膜实体，归一化匹配其包含的所有通用型号 (allModels)
    const primaryFilms = rawData.value.filter(item => item.isPrimary);
    const results = [];

    primaryFilms.forEach(item => {
      const allModels = item.allModels || [
        { brand: item.brand, series: item.series, model: item.model, variant: item.variant, fullName: item.fullName },
        ...item.compatibles
      ];

      // 检查当前主膜的通用型号列表中，是否有型号符合用户的下拉筛选
      const matchedModel = allModels.find(m => {
        if (selectedBrand.value && m.brand !== selectedBrand.value) return false;
        if (selectedSeries.value && m.series !== selectedSeries.value) return false;
        if (selectedModel.value && m.model !== selectedModel.value) return false;
        if (selectedVariant.value && m.variant !== selectedVariant.value) return false;
        return true;
      });

      // 匹配成功时，将对应的主膜实体放入结果中，并标注用户查询的型号名称
      if (matchedModel) {
        results.push({
          ...item,
          matchedQueryModel: (hasActiveModelFilter.value ? matchedModel.fullName : null)
        });
      }
    });

    return results;
  }
});
</script>

<style>
/* 基础样式与字体设置 */
:root {
  --primary-color: #1e6091;
  --bg-gradient: linear-gradient(135deg, #f4f7fb 0%, #e9eef5 100%);
  --text-dark: #1f2937;
  --text-muted: #6b7280;
  --border-color: #d1d5db;
}

* { box-sizing: border-box; margin: 0; padding: 0; }

body {
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
  background: var(--bg-gradient);
  color: var(--text-dark);
  font-size: 18px;
  line-height: 1.5;
  min-height: 100vh;
}

.app-container { max-width: 1100px; margin: 0 auto; padding: 16px; }

/* 顶部导航与 Header */
.app-header { text-align: center; padding: 20px 16px; background: #ffffff; border-radius: 16px; box-shadow: 0 4px 12px rgba(0,0,0,0.06); margin-bottom: 20px; }
.header-top { display: flex; justify-content: flex-start; margin-bottom: 16px; }

.mode-nav {
  display: flex;
  gap: 12px;
  background: #e2e8f0;
  border: 2px solid #cbd5e1;
  padding: 6px;
  border-radius: 14px;
  width: 100%;
  box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.04);
}

.nav-tab {
  flex: 1;
  border: none;
  background: transparent;
  padding: 14px 20px;
  font-size: 19px;
  font-weight: 700;
  border-radius: 10px;
  cursor: pointer;
  color: #475569;
  transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
  text-align: center;
}

.nav-tab:hover:not(.active) {
  background: rgba(255, 255, 255, 0.6);
  color: #1e293b;
}

.nav-tab.active {
  background: var(--primary-color);
  color: #ffffff;
  font-weight: 800;
  box-shadow: 0 4px 14px rgba(30, 96, 145, 0.35);
  transform: translateY(-1px);
}

.subtitle { font-size: 18px; font-weight: bold; color: #0284c7; margin-top: 6px; }

/* 筛选卡片与表单组件样式 */
.filter-card { background: #ffffff; padding: 24px; border-radius: 16px; box-shadow: 0 4px 16px rgba(0,0,0,0.08); margin-bottom: 24px; border: 2px solid #e2e8f0; }
.card-title { display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px; }
.title-group { display: flex; align-items: center; }
.step-num { background: var(--primary-color); color: #ffffff; width: 34px; height: 34px; border-radius: 50%; display: inline-flex; align-items: center; justify-content: center; font-weight: bold; margin-right: 10px; }
.card-title h2 { font-size: 22px; color: var(--primary-color); display: flex; align-items: center; }

.btn-reset {
  background: #fee2e2; color: #dc2626; border: 2px solid #fca5a5; padding: 10px 18px; border-radius: 12px; font-size: 18px; font-weight: bold; cursor: pointer; transition: all 0.2s ease;
}
.btn-reset:hover { background: #fca5a5; color: #991b1b; }

.field-label { display: block; font-size: 19px; font-weight: bold; color: #374151; margin-bottom: 8px; }

.senior-input, .senior-select {
  width: 100%; padding: 14px 16px; font-size: 18px; font-weight: bold; border: 2px solid var(--border-color); border-radius: 12px; background-color: #f9fafb; color: var(--text-dark); transition: all 0.2s ease;
}
.senior-input:focus, .senior-select:focus { outline: none; border-color: var(--primary-color); background-color: #ffffff; box-shadow: 0 0 0 4px rgba(30, 96, 145, 0.15); }
.senior-select:disabled { background: #f1f5f9; border-color: #cbd5e1; color: #94a3b8; cursor: not-allowed; }

.tolerance-tip { display: block; font-size: 15px; color: var(--text-muted); margin-top: 6px; }

.size-inputs-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 20px; }
.cascade-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 16px; }
.form-group { display: flex; flex-direction: column; }

/* 匹配结果卡片列表样式 */
.results-section { margin-top: 24px; }
.results-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px; }
.results-count { display: flex; align-items: center; }
.results-count h2 { font-size: 24px; color: var(--primary-color); display: flex; align-items: center; }
.highlight-count { color: #d97706; font-weight: 900; margin: 0 4px; }
.cards-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); gap: 20px; }
.film-card { background: #ffffff; border-radius: 16px; padding: 20px; box-shadow: 0 4px 16px rgba(0,0,0,0.06); border: 2px solid #e2e8f0; transition: transform 0.2s ease, box-shadow 0.2s ease; }
.film-card:hover { transform: translateY(-2px); box-shadow: 0 8px 24px rgba(0,0,0,0.1); }

.card-header { display: flex; align-items: center; gap: 10px; margin-bottom: 14px; }
.brand-badge { background: var(--primary-color); color: #ffffff; font-size: 15px; font-weight: bold; padding: 4px 10px; border-radius: 8px; }
.phone-name { font-size: 24px; font-weight: 800; color: #0f172a; }

/* 核心尺寸展示框 */
.screen-box { background: #f0fdf4; border: 2px solid #86efac; border-radius: 14px; padding: 14px 18px; display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px; }
.dim-main { display: flex; flex-direction: column; }
.dim-label { font-size: 16px; color: #166534; font-weight: bold; }
.dim-val { font-size: 26px; font-weight: 900; color: #15803d; }

.type-pill { color: #ffffff; font-size: 16px; font-weight: bold; padding: 6px 16px; border-radius: 20px; }
.type-full { background: #7c3aed; }
.type-notch { background: #2563eb; }
.type-center { background: #db2777; }
.type-left { background: #d97706; }
.type-right { background: #059669; }

/* 详细参数表格 */
.spec-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 8px 12px; background: #f8fafc; padding: 14px; border-radius: 12px; margin-bottom: 16px; font-size: 18px; }
.spec-item { display: flex; gap: 6px; }
.spec-item .label { color: #64748b; }
.spec-item .val { color: #0f172a; }
.spec-item .val.bold { font-weight: bold; }
.spec-item .val.high { font-weight: bold; color: #0284c7; }

/* 通用型号标签区 */
.compat-section { border-top: 2px dashed #e2e8f0; padding-top: 14px; }
.compat-title { font-size: 17px; font-weight: bold; color: #334155; margin-bottom: 10px; }
.compat-tags { display: flex; flex-wrap: wrap; gap: 8px; }
.compat-tag { background: #e0f2fe; color: #0369a1; font-size: 16px; font-weight: bold; padding: 6px 12px; border-radius: 10px; border: 1px solid #bae6fd; }

.compat-tag.primary-tag {
  border-color: #7dd3fc;
}

/* 高亮用户查询选中的型号标签 */
.compat-tag.target-highlight {
  background: #dcfce7 !important;
  color: #15803d !important;
  border: 2px solid #22c55e !important;
  font-weight: 800 !important;
  box-shadow: 0 2px 6px rgba(34, 197, 94, 0.3);
}

/* 无数据占位框 */
.empty-state { text-align: center; background: #ffffff; padding: 40px 20px; border-radius: 16px; border: 2px dashed #cbd5e1; }
.empty-state h3 { font-size: 22px; color: #334155; margin-bottom: 8px; }
.empty-state p { color: #64748b; font-size: 17px; margin-bottom: 20px; }

.btn-reset-large {
  background: var(--primary-color); color: #ffffff; border: none; font-size: 19px; font-weight: bold; padding: 12px 24px; border-radius: 12px; cursor: pointer;
}
</style>
