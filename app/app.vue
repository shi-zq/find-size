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
            📐 按尺寸查找 (Search by Size)
          </button>
          <button 
            :class="['nav-tab', { active: currentMode === 'model' }]" 
            @click="switchMode('model')"
          >
            📱 按型号查找 (Search by Model)
          </button>
        </nav>
      </div>

      <div class="header-content">
        <div class="logo-area">
          <span class="icon">📱</span>
          <h1>手机膜尺寸与型号查询</h1>
        </div>
        <p class="subtitle">Made by Fabio</p>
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
            🔄 清空尺寸
          </button>
        </div>

        <div class="size-inputs-grid">
          <!-- Height Input (mm) -->
          <div class="form-group">
            <label for="height-input" class="field-label">📐 膜高度 (mm)：</label>
            <input 
              id="height-input"
              v-model.number="inputHeight"
              type="number" 
              inputmode="numeric"
              pattern="[0-9]*"
              placeholder="例如：158" 
              class="senior-input"
            />
            <span class="tolerance-tip">💡 自动允许 -2mm 高度容差 (匹配：{{ heightRangeText }})</span>
          </div>

          <!-- Width Input (mm) -->
          <div class="form-group">
            <label for="width-input" class="field-label">📏 膜宽度 (mm)：</label>
            <input 
              id="width-input"
              v-model.number="inputWidth"
              type="number" 
              inputmode="numeric"
              pattern="[0-9]*"
              placeholder="例如：74" 
              class="senior-input"
            />
          </div>

          <!-- Screen Type Filter (Optional) -->
          <div class="form-group">
            <label for="type-select" class="field-label">🏷️ 屏幕打孔类型 (可选)：</label>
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
            🔄 清空重选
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
                {{ s === '--' ? '无系列 (--)' : s }}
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
                {{ v === '--' ? '标准版 (--)' : v }}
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
          <span class="empty-icon">🔍</span>
          <h3>没有找到匹配的手机尺寸或型号</h3>
          <p>请尝试修改输入的毫米尺寸或清空筛选条件重新查找。</p>
          <button class="btn-reset-large" @click="resetCurrentFilters">重置所有筛选</button>
        </div>

        <!-- Senior Big Cards List -->
        <div v-else class="cards-grid">
          <div v-for="item in filteredList" :key="item.id" class="film-card">
            <div class="card-header">
              <div class="brand-badge">{{ item.brand }}</div>
              <h3 class="phone-name">{{ item.fullName }}</h3>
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
                <span class="val">{{ item.series === '--' ? '无' : item.series }}</span>
              </div>
              <div class="spec-item">
                <span class="label">型号:</span>
                <span class="val bold">{{ item.model }}</span>
              </div>
              <div class="spec-item">
                <span class="label">版本:</span>
                <span class="val">{{ item.variant === '--' ? '标准版' : item.variant }}</span>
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
            <div v-if="item.compatibles && item.compatibles.length > 0" class="compat-section">
              <div class="compat-title">
                🔗 共同可使用的通用手机型号 ({{ item.compatibles.length }}款)：
              </div>
              <div class="compat-tags">
                <span v-for="c in item.compatibles" :key="c.id" class="compat-tag">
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

const rawData = ref([]);
const currentMode = ref('size'); // Default/Home: 'size' (Search by Size)

// Search by Size States
const inputHeight = ref(null);
const inputWidth = ref(null);
const selectedType = ref('');

// Search by Model States
const selectedBrand = ref('');
const selectedSeries = ref('');
const selectedModel = ref('');
const selectedVariant = ref('');

onMounted(async () => {
  try {
    const res = await fetch('/api/films');
    if (res.ok) {
      rawData.value = await res.json();
    }
  } catch (err) {
    console.error('Failed to fetch /api/films:', err);
  }
});

function switchMode(mode) {
  currentMode.value = mode;
}

function getTypeClass(typeStr) {
  if (!typeStr) return 'type-notch';
  if (typeStr.includes('全面屏')) return 'type-full';
  if (typeStr.includes('水滴屏')) return 'type-notch';
  if (typeStr.includes('中打孔')) return 'type-center';
  if (typeStr.includes('左打孔')) return 'type-left';
  if (typeStr.includes('右打孔')) return 'type-right';
  return 'type-notch';
}

// Height Range Helper Text
const heightRangeText = computed(() => {
  if (inputHeight.value !== null && inputHeight.value !== '' && !isNaN(inputHeight.value)) {
    const h = Number(inputHeight.value);
    return `${h - 2} ~ ${h + 1} mm`;
  }
  return '输入高度后显示范畴';
});

// Size Filter Handlers
const hasActiveSizeFilter = computed(() => {
  return (inputHeight.value !== null && inputHeight.value !== '') || 
         (inputWidth.value !== null && inputWidth.value !== '') || 
         selectedType.value !== '';
});

const resetSizeFilters = () => {
  inputHeight.value = null;
  inputWidth.value = null;
  selectedType.value = '';
};

// Model Filter Handlers
const hasActiveModelFilter = computed(() => {
  return selectedBrand.value || selectedSeries.value || selectedModel.value || selectedVariant.value;
});

const resetModelFilters = () => {
  selectedBrand.value = '';
  selectedSeries.value = '';
  selectedModel.value = '';
  selectedVariant.value = '';
};

const resetCurrentFilters = () => {
  if (currentMode.value === 'size') {
    resetSizeFilters();
  } else {
    resetModelFilters();
  }
};

// Model Cascade Dropdowns Options
const brandOptions = computed(() => {
  const brands = new Set();
  rawData.value.forEach(item => {
    if (item.brand) brands.add(item.brand);
  });
  return Array.from(brands).sort();
});

const seriesOptions = computed(() => {
  const seriesSet = new Set();
  rawData.value.forEach(item => {
    if (!selectedBrand.value || item.brand === selectedBrand.value) {
      if (item.series) seriesSet.add(item.series);
    }
  });
  return Array.from(seriesSet).sort();
});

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

// Filtered List Computation
const filteredList = computed(() => {
  return rawData.value.filter(item => {
    if (currentMode.value === 'size') {
      // Filter by Height (mm) with -2mm ~ +1mm tolerance
      if (inputHeight.value !== null && inputHeight.value !== '' && !isNaN(inputHeight.value)) {
        const h = Number(inputHeight.value);
        if (!item.screen || item.screen.height < h - 2 || item.screen.height > h + 1) {
          return false;
        }
      }
      // Filter by Width (mm)
      if (inputWidth.value !== null && inputWidth.value !== '' && !isNaN(inputWidth.value)) {
        const w = Number(inputWidth.value);
        if (!item.screen || item.screen.width !== w) return false;
      }
      // Filter by Screen Type
      if (selectedType.value) {
        if (!item.screen || !item.screen.type || !item.screen.type.includes(selectedType.value)) return false;
      }
      return true;
    } else {
      // Filter by Model Cascade
      if (selectedBrand.value && item.brand !== selectedBrand.value) return false;
      if (selectedSeries.value && item.series !== selectedSeries.value) return false;
      if (selectedModel.value && item.model !== selectedModel.value) return false;
      if (selectedVariant.value && item.variant !== selectedVariant.value) return false;
      return true;
    }
  });
});
</script>

<style>
/* Base Styles & Senior-Friendly Typography */
:root {
  --primary-color: #1e6091;
  --primary-hover: #1a4971;
  --bg-gradient: linear-gradient(135deg, #f4f7fb 0%, #e9eef5 100%);
  --card-bg: #ffffff;
  --text-dark: #1f2937;
  --text-muted: #6b7280;
  --border-color: #d1d5db;
  --accent-color: #059669;
}

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, "Noto Sans", sans-serif;
  background: var(--bg-gradient);
  color: var(--text-dark);
  font-size: 18px;
  line-height: 1.5;
  min-height: 100vh;
}

.app-container {
  max-width: 1100px;
  margin: 0 auto;
  padding: 16px;
}

/* Header */
.app-header {
  text-align: center;
  padding: 20px 16px;
  background: #ffffff;
  border-radius: 16px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.06);
  margin-bottom: 20px;
}

.header-top {
  display: flex;
  justify-content: flex-start;
  margin-bottom: 16px;
}

.mode-nav {
  display: flex;
  gap: 10px;
  background: #f1f5f9;
  padding: 6px;
  border-radius: 14px;
  width: 100%;
}

.nav-tab {
  flex: 1;
  border: none;
  background: transparent;
  padding: 12px 16px;
  font-size: 18px;
  font-weight: bold;
  border-radius: 10px;
  cursor: pointer;
  color: #64748b;
  transition: all 0.2s ease;
  text-align: center;
}

.nav-tab.active {
  background: var(--primary-color);
  color: #ffffff;
  box-shadow: 0 4px 10px rgba(30, 96, 145, 0.25);
}

.logo-area {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
}

.logo-area .icon {
  font-size: 32px;
}

.logo-area h1 {
  font-size: 26px;
  color: var(--primary-color);
  font-weight: 800;
}

.subtitle {
  font-size: 18px;
  font-weight: bold;
  color: #0284c7;
  margin-top: 6px;
}

/* Card & Form Component Styles */
.filter-card {
  background: #ffffff;
  padding: 24px;
  border-radius: 16px;
  box-shadow: 0 4px 16px rgba(0,0,0,0.08);
  margin-bottom: 24px;
  border: 2px solid #e2e8f0;
}

.card-title {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 20px;
}

.title-group {
  display: flex;
  align-items: center;
}

.step-num {
  background: var(--primary-color);
  color: #ffffff;
  width: 34px;
  height: 34px;
  border-radius: 50%;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  font-size: 19px;
  margin-right: 10px;
}

.card-title h2 {
  font-size: 22px;
  color: var(--primary-color);
  display: flex;
  align-items: center;
}

.btn-reset {
  background: #fee2e2;
  color: #dc2626;
  border: 2px solid #fca5a5;
  padding: 10px 18px;
  border-radius: 12px;
  font-size: 18px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.2s ease;
}

.btn-reset:hover {
  background: #fca5a5;
  color: #991b1b;
}

.field-label {
  display: block;
  font-size: 19px;
  font-weight: bold;
  color: #374151;
  margin-bottom: 8px;
}

.tolerance-tip {
  display: block;
  font-size: 14px;
  color: #0284c7;
  font-weight: bold;
  margin-top: 6px;
}

.size-inputs-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
  gap: 20px;
}

.senior-input {
  width: 100%;
  height: 58px;
  font-size: 22px;
  font-weight: bold;
  padding: 10px 18px;
  border: 3px solid #64748b;
  border-radius: 14px;
  background: #ffffff;
  color: #0f172a;
  outline: none;
  transition: border-color 0.2s;
}

.senior-input:focus {
  border-color: var(--primary-color);
  box-shadow: 0 0 0 4px rgba(30, 96, 145, 0.2);
}

/* Cascade Grid */
.cascade-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
  gap: 18px;
}

.form-group {
  display: flex;
  flex-direction: column;
}

.senior-select {
  height: 58px;
  font-size: 20px;
  font-weight: bold;
  padding: 10px 16px;
  border: 3px solid #64748b;
  border-radius: 14px;
  background: #ffffff;
  color: #0f172a;
  outline: none;
  cursor: pointer;
}

.senior-select:focus {
  border-color: var(--primary-color);
  box-shadow: 0 0 0 4px rgba(30, 96, 145, 0.2);
}

.senior-select:disabled {
  background: #f1f5f9;
  border-color: #cbd5e1;
  color: #94a3b8;
  cursor: not-allowed;
}

/* Results Header */
.results-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 18px;
}

.results-count {
  display: flex;
  align-items: center;
}

.results-count h2 {
  font-size: 22px;
  color: var(--primary-color);
  display: flex;
  align-items: center;
}

.highlight-count {
  color: var(--accent-color);
  font-size: 28px;
  font-weight: 800;
  margin: 0 6px;
}

/* Cards Grid */
.cards-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
  gap: 20px;
}

.film-card {
  background: #ffffff;
  border-radius: 16px;
  padding: 22px;
  box-shadow: 0 4px 14px rgba(0,0,0,0.06);
  border: 3px solid #cbd5e1;
  transition: transform 0.2s, border-color 0.2s;
}

.film-card:hover {
  border-color: var(--primary-color);
  transform: translateY(-2px);
}

.card-header {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 14px;
}

.brand-badge {
  background: #0284c7;
  color: #ffffff;
  font-size: 16px;
  font-weight: bold;
  padding: 4px 12px;
  border-radius: 8px;
  white-space: nowrap;
}

.phone-name {
  font-size: 24px;
  font-weight: 800;
  color: #0f172a;
}

/* Core Screen Highlight Box */
.screen-box {
  background: #f0fdf4;
  border: 2px solid #86efac;
  border-radius: 14px;
  padding: 14px 18px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
}

.dim-main {
  display: flex;
  flex-direction: column;
}

.dim-label {
  font-size: 16px;
  color: #166534;
  font-weight: bold;
}

.dim-val {
  font-size: 26px;
  font-weight: 900;
  color: #15803d;
}

.type-pill {
  color: #ffffff;
  font-size: 16px;
  font-weight: bold;
  padding: 6px 16px;
  border-radius: 20px;
}

.type-full { background: #7c3aed; }
.type-notch { background: #2563eb; }
.type-center { background: #db2777; }
.type-left { background: #d97706; }
.type-right { background: #059669; }

/* Specs Grid */
.spec-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 8px 12px;
  background: #f8fafc;
  padding: 14px;
  border-radius: 12px;
  margin-bottom: 16px;
  font-size: 18px;
}

.spec-item {
  display: flex;
  gap: 6px;
}

.spec-item .label {
  color: #64748b;
}

.spec-item .val {
  color: #0f172a;
}

.spec-item .val.bold {
  font-weight: bold;
}

.spec-item .val.high {
  font-weight: bold;
  color: #0284c7;
}

/* Compat Section */
.compat-section {
  border-top: 2px dashed #e2e8f0;
  padding-top: 14px;
}

.compat-title {
  font-size: 17px;
  font-weight: bold;
  color: #334155;
  margin-bottom: 10px;
}

.compat-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.compat-tag {
  background: #e0f2fe;
  color: #0369a1;
  font-size: 16px;
  font-weight: bold;
  padding: 6px 12px;
  border-radius: 10px;
  border: 1px solid #bae6fd;
}

/* Empty State */
.empty-state {
  text-align: center;
  background: #ffffff;
  padding: 40px 20px;
  border-radius: 16px;
  border: 2px dashed #cbd5e1;
}

.empty-icon {
  font-size: 48px;
  display: block;
  margin-bottom: 12px;
}

.empty-state h3 {
  font-size: 22px;
  color: #334155;
  margin-bottom: 8px;
}

.empty-state p {
  color: #64748b;
  font-size: 17px;
  margin-bottom: 20px;
}

.btn-reset-large {
  background: var(--primary-color);
  color: #ffffff;
  border: none;
  font-size: 19px;
  font-weight: bold;
  padding: 12px 24px;
  border-radius: 12px;
  cursor: pointer;
}
</style>
