# 📱 手机膜尺寸与型号查询系统 (Find-Size) - AI 架构与设计指南 (AI Context & Architecture Guide)

本文档专为 **AI 编程助手 / Agent / 新加入的开发者** 编写，旨在提供本项目的完整业务背景、架构设计、数据流向、核心算法、数据库结构及运维工具链说明，以便快速理解和进行后续迭代。

---

## 📑 目录 (Table of Contents)
1. [项目定位与业务背景](#1-项目定位与业务背景)
2. [技术栈总览](#2-技术栈总览)
3. [系统整体架构与数据流](#3-系统整体架构与数据流)
4. [数据库与数据模型 (Data Schema)](#4-数据库与数据模型-data-schema)
5. [后端聚合与 API 逻辑 (Server API)](#5-后端聚合与-api-逻辑-server-api)
6. [前端交互与核心匹配算法 (Frontend Logic)](#6-前端交互与核心匹配算法-frontend-logic)
7. [数据维护工具链 (Excel ↔ Supabase 同步)](#7-数据维护工具链-excel--supabase-同步)
8. [项目目录树结构](#8-项目目录树结构)
9. [开发环境与常见注意事项](#9-开发环境与常见注意事项)

---

## 1. 项目定位与业务背景

### 1.1 业务痛点
线下门店或仓库中，手机膜通常以**特定实体主膜（Primary Film / Nome）**进行包装和存货。然而由于不同手机机型屏幕尺寸和开孔相似，**一张主膜可以完美兼容（通用）多款手机型号**。
- **场景 A（按尺寸找膜）**：客户拿着裸机或仅知尺寸，店员测量高/宽后需要快速找到仓库里现存的实体主膜包装。
- **场景 B（按型号找膜）**：客户报出冷门或特定型号（如 `A17`），店员需要立即知道该型号对应仓库里存放的哪款主膜（如 `A16`），避免找不到膜。

### 1.2 核心概念定义
- **主膜 (Primary Film)**：仓库中有实物包装印刷的基准型号（`isPrimary === true`）。
- **从属通用型号 (Compatible Models / Associati)**：物理上可直接共用该主膜的其他手机型号。
- **Nome (完整型号显示名称)**：由 `brand` + `series` + `model` + `variant` 拼接而成（例如 `Samsung Galaxy A 02s`）。当 `series` 或 `variant` 为 `--` 时自动忽略。

---

## 2. 技术栈总览

| 模块 | 选型 | 版本/说明 |
| :--- | :--- | :--- |
| **应用框架** | Nuxt 4 (Vue 3) | `nuxt: ^4.5.2`, `vue: ^3.5.41` |
| **构建工具** | Vite 8 + Nitro 2 | `Vite 8.2.1`, `Nitro 2.13.4` |
| **数据库/BaaS** | Supabase (PostgreSQL) | `@supabase/supabase-js: ^2.112.3` |
| **离线与数据工具** | Python 3 + openpyxl | `generate_excel.py`, `generate_sql.py` |
| **CSS 设计** | 原生 CSS (无外部 UI 库) | 针对大屏/老年友好优化的清晰卡片式设计 (Senior UI) |

---

## 3. 系统整体架构与数据流

```mermaid
graph TD
    subgraph 数据库层 (Supabase PostgreSQL)
        T_Phone[(phone 表\n手机基础信息)]
        T_Screen[(screen 表\n屏幕尺寸与打孔)]
        T_Assoc[(associate 表\n主膜与通用关系)]
    end

    subgraph 后端聚合层 (Nuxt Nitro Server Route)
        API["/api/films (server/api/films.get.ts)"]
        T_Phone --> API
        T_Screen --> API
        T_Assoc --> API
        API -->|组装主膜与 allModels 树状扁平数据| JSON_RESP[JSON Array]
    end

    subgraph 前端应用层 (Nuxt / Vue 3 App)
        App["app/app.vue"]
        JSON_RESP --> App
        
        subgraph 模式一：按尺寸查找
            Input_Size["输入高/宽 (mm) & 打孔类型"]
            Filter_Size["容差计算 (-2mm高 / -1mm宽)\n仅展示 isPrimary 实体主膜"]
            Input_Size --> Filter_Size
        end
        
        subgraph 模式二：按型号查找
            Select_Cascade["4级级联: 品牌 ➔ 系列 ➔ 型号 ➔ 版本"]
            Filter_Model["穿透匹配 allModels\n定位主膜 + 目标型号高亮 (⭐)"]
            Select_Cascade --> Filter_Model
        end
        
        Filter_Size --> CardsGrid["渲染卡片列表 (Cards Grid)"]
        Filter_Model --> CardsGrid
    end

    subgraph 离线数据维护工具 (Python)
        Excel["手机膜_Supabase维护表.xlsx"]
        Script_Excel["generate_excel.py\n(Supabase ➔ Excel)"]
        Script_SQL["generate_sql.py\n(Excel ➔ update_supabase.sql)"]
        
        Supabase_Rest["Supabase REST API"] --> Script_Excel --> Excel
        Excel --> Script_SQL --> SQL_File["update_supabase.sql"]
    end
```

---

## 4. 数据库与数据模型 (Data Schema)

Supabase 中主要维护 3 张核心数据表：

### 4.1 `phone` 表 (手机型号表)
| 字段 | 类型 | 示例值 | 说明 |
| :--- | :--- | :--- | :--- |
| `id` | `int` (PK, 自增) | `1` | 唯一标识 |
| `brand` | `text` | `Samsung` | 品牌 (如 Samsung, Apple, Xiaomi, Realme, Honor) |
| `series` | `text` | `Galaxy A` | 系列 (无系列时使用 `--`) |
| `model` | `text` | `02s` | 具体型号 |
| `variant` | `text` | `5G` | 版本/变体 (标准版或无版本时使用 `--`) |

### 4.2 `screen` 表 (屏幕尺寸与开孔)
| 字段 | 类型 | 示例值 | 说明 |
| :--- | :--- | :--- | :--- |
| `phone_id` | `int` (PK, FK -> `phone.id`) | `1` | 关联的手机 ID (一对一) |
| `width` | `int` | `74` | 屏幕宽度 (mm) |
| `height` | `int` | `158` | 屏幕高度 (mm) |
| `type` | `text` | `水滴屏` | 打孔类型 (`水滴屏` / `全面屏` / `中打孔` / `左打孔` / `右打孔`) |

### 4.3 `associate` 表 (主从通用关系)
| 字段 | 类型 | 示例值 | 说明 |
| :--- | :--- | :--- | :--- |
| `id` | `int` (PK, 自增) | `1` | 关联记录 ID |
| `phone_id` | `int` (FK -> `phone.id`) | `1` | **主膜手机 ID** (拥有实物包装的型号) |
| `compatible_phone_id` | `int` (FK -> `phone.id`) | `2` | **通用从属手机 ID** (可使用该主膜的型号) |

> 📌 **主膜判定核心规则**：
> 凡是出现在 `associate.compatible_phone_id` 里的手机均为**从属型号**；未出现在 `compatible_phone_id` 中的手机均为**实体主膜 (`isPrimary: true`)**。

---

## 5. 后端聚合与 API 逻辑 (Server API)

文件位置：[`server/api/films.get.ts`](file:///C:/Users/zhiqi/Desktop/find-size/server/api/films.get.ts)

### 5.1 聚合流程 6 步法
1. **拉取全表**：并行/顺序拉取 `phone`, `screen`, `associate` 全量数据。
2. **建立索引映射**：建立 `screensMap` (`phone_id` -> `screen`) 与 `associatedPhoneIds` 集合 (`Set<compatible_phone_id>`)。
3. **初构手机对象**：
   - 拼接 `fullName`。
   - 标记 `isPrimary = !associatedPhoneIds.has(phone.id)`。
4. **组装通用关系**：
   - 遍历 `associate` 表，将从属机型加入主膜的 `compatibles` 数组。
   - 标记从属机型的 `primaryFilmId` 与 `primaryFilmName`。
   - 若从属机型未填尺寸，自动继承主膜的 `screen` 规格。
5. **生成完整集合 (`allModels`)**：
   - 为主膜实体生成 `allModels = [主膜自身, ...compatibles]`。
6. **返回数据格式**：返回组装后的扁平手机对象数组。

---

## 6. 前端交互与核心匹配算法 (Frontend Logic)

文件位置：[`app/app.vue`](file:///C:/Users/zhiqi/Desktop/find-size/app/app.vue)

### 6.1 模式 1：按尺寸查找 (`currentMode === 'size'`)
- **展示过滤**：`item.isPrimary === true`（只展示实体主膜卡片，防止同尺寸重复刷屏）。
- **贴合容差算法 (严禁大于手机，只允许微偏小)**：
  - **高度容差**：`inputHeight - 2 <= screen.height <= inputHeight`
  - **宽度容差**：`inputWidth - 1 <= screen.width <= inputWidth`
- **屏幕类型过滤**：`screen.type.includes(selectedType)`。
- **误差升序排序 (贴合精度优先)**：
  - 计算各匹配项的尺寸误差：`diffH = |screen.height - inputHeight|`，`diffW = |screen.width - inputWidth|`。
  - 排序优先级：`总误差 (diffH + diffW) ASC` ➔ `宽度误差 (diffW) ASC`（宽度容差要求更高）➔ `高度误差 (diffH) ASC` ➔ `ID ASC`。
  - 0 误差的完美匹配卡片必定排在最前面。


### 6.2 模式 2：按型号查找 (`currentMode === 'model'`)
- **4 级动态级联筛选器**：
  1. 品牌 (`brandOptions`)：从全部数据中提取唯一品牌列表。
  2. 系列 (`seriesOptions`)：根据已选品牌联动过滤。
  3. 型号 (`modelOptions`)：根据已选品牌 + 系列联动过滤。
  4. 版本 (`variantOptions`)：根据已选品牌 + 系列 + 型号联动过滤。
- **穿透主膜匹配机制**：
  - 遍历所有主膜实体及其 `allModels` 列表。
  - 无论用户选择的是主膜还是其任何一个通用型号，均命中该主膜卡片。
  - 在卡片底部通用列表中，通过 `matchedQueryModel` 将用户搜寻的目标型号以绿色高亮（⭐）展示。

### 6.3 卡片头部呈现规范
- **品牌与型号去重**：卡片顶部左侧通过 `brand-badge` 高亮展示品牌（例如 `[Samsung]`），右侧大标题通过 `getModelTitle(item)` 提取除去品牌后的 `系列 + 型号 + 版本`（例如 `Galaxy A 02s`），避免出现 `[Samsung] Samsung Galaxy A 02s` 的品牌词冗余重复。


---

## 7. 数据维护工具链 (Excel ↔ Supabase 同步)

为了便于非技术人员（库管、店员）批量维护数据，项目提供了双向维护工具：

```
Supabase 数据库 ──(generate_excel.py)──> Excel 维护表 (.xlsx)
                                                │ (人工编辑修改/新增)
                                                ▼
Supabase 数据库 <──(执行 SQL)── update_supabase.sql <──(generate_sql.py)
```

### 7.1 打孔代码转换规范 (Fabio Code)
| 代码字符 | 中文含义 | CSS 标签样式 |
| :---: | :---: | :---: |
| `u` | 水滴屏 | 蓝色徽章 (`type-notch`) |
| `l` | 左打孔 | 橙色徽章 (`type-left`) |
| `c` | 中打孔 | 粉色徽章 (`type-center`) |
| `f` | 全面屏 | 紫色徽章 (`type-full`) |
| `r` | 右打孔 | 绿色徽章 (`type-right`) |

### 7.2 脚本说明与执行指令
- **导出 Excel**：`npm run export:excel`（执行 `generate_excel.py`）
  - 调用 Supabase REST API 拉取最新全量数据，自动计算最大关联数，生成包含 `id, brand, series, model, variant, nome, type, height, width, associati_1..N` 格式的 Excel 表格。
- **生成更新 SQL**：`npm run export:sql`（执行 `generate_sql.py`）
  - 读取 Excel 维护表，智能解析 `phone`、`screen` 尺寸规格与全量 `associati_1..N` 通用关联关系。
  - 自动处理多表事务级 `UPDATE phone`、`UPSERT screen` 以及 `DELETE + INSERT associate`，生成即拷即用的 `update_supabase.sql`。

---

## 8. 项目目录树结构

```text
find-size/
├── app/
│   └── app.vue                  # 前端核心页面 (UI、双模式切换、级联筛选、卡片渲染)
├── server/
│   └── api/
│       └── films.get.ts         # Nitro 后端 API (从 Supabase 提取并多表聚合成树形数据)
├── data/                        # 原始 CSV 备份数据
│   ├── phone.csv                # 手机型号表快照
│   ├── screen.csv               # 屏幕尺寸表快照
│   └── associate.csv            # 主从关联表快照
├── public/
│   ├── data/
│   │   └── film_data.json       # 静态备用/离线测试数据
│   ├── favicon.ico
│   └── robots.txt
├── generate_excel.py            # Python: Supabase ➔ Excel 导出工具
├── generate_sql.py              # Python: Excel ➔ SQL 批量更新生成工具
├── 手机膜_Supabase维护表.xlsx      # Excel 维护模板文件
├── update_supabase.sql          # 自动生成的数据库同步 SQL
├── nuxt.config.ts               # Nuxt 配置文件
├── package.json                 # 项目依赖与 npm Scripts
├── .env                         # 环境变量配置 (SUPABASE_URL, SUPABASE_KEY，切勿泄露)
├── README.md                    # 用户端功能介绍
└── AI_CONTEXT.md                # [本文件] 面向 AI 的系统架构与设计说明书
```

---

## 9. 开发环境与常见注意事项

### 9.1 启动与常用命令
- **开发服务启动**：
  ```bash
  npm run dev   # 或 Windows PowerShell 下使用: npm.cmd run dev
  ```
- **从 Supabase 导出最新 Excel 维护表**：
  ```bash
  npm run export:excel
  ```
- **从 Excel 重新生成 Supabase 更新 SQL 脚本**：
  ```bash
  npm run export:sql
  ```
- **服务端口**：默认运行在 `http://localhost:3000/`

### 9.2 关键注意事项
1. **环境变量**：本地运行必须配置 `.env` 并在其中设置 `SUPABASE_URL` 和 `SUPABASE_KEY`。
2. **容差不可倒置**：按尺寸查找时，屏幕膜的尺寸绝对**不能大于**手机物理上限，因此计算公式只能为 `-2mm <= diff <= 0mm`。
3. **占位符规范**：数据中的空系列或空版本必须使用 `--`，不能随意修改为 `null` 或空字符串，以保持与 Excel 工具链及级联筛选一致。
