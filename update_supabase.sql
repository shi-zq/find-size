-- ========================================================
-- 📱 Supabase 数据库批量更新 SQL 脚本
-- 生成原理: 依据 Excel 维护表自动生成 SQL 指令
-- 使用方法: 复制全部 SQL 内容并粘贴到 Supabase SQL Editor 执行即可
-- ========================================================

BEGIN;

-- --------------------------------------------------------
-- 更新手机记录 ID 1 (Samsung Galaxy A 02s)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '02s', variant = '--' WHERE id = 1;
INSERT INTO screen (phone_id, width, height, type) VALUES (1, 74, 158, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 15 (Samsung Galaxy A 05)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '05', variant = '--' WHERE id = 15;
INSERT INTO screen (phone_id, width, height, type) VALUES (15, 71, 162, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 19 (Samsung Galaxy A 10)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '10', variant = '--' WHERE id = 19;
INSERT INTO screen (phone_id, width, height, type) VALUES (19, 68, 148, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 20 (Samsung Galaxy A 11)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '11', variant = '--' WHERE id = 20;
INSERT INTO screen (phone_id, width, height, type) VALUES (20, 69, 155, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 21 (Samsung Galaxy A 13 5G)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '13', variant = '5G' WHERE id = 21;
INSERT INTO screen (phone_id, width, height, type) VALUES (21, 69, 157, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 29 (Samsung Galaxy A 14)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '14', variant = '--' WHERE id = 29;
INSERT INTO screen (phone_id, width, height, type) VALUES (29, 72, 162, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 31 (Samsung Galaxy A 15)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '15', variant = '--' WHERE id = 31;
INSERT INTO screen (phone_id, width, height, type) VALUES (31, 72, 156, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 33 (Samsung Galaxy A 16)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '16', variant = '--' WHERE id = 33;
INSERT INTO screen (phone_id, width, height, type) VALUES (33, 74, 161, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 36 (Samsung Galaxy A 20 2019)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '20', variant = '2019' WHERE id = 36;
INSERT INTO screen (phone_id, width, height, type) VALUES (36, 68, 152, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 48 (Samsung Galaxy A 20e)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '20e', variant = '--' WHERE id = 48;
INSERT INTO screen (phone_id, width, height, type) VALUES (48, 63, 140, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 49 (Samsung Galaxy A 20e 2019)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '20e', variant = '2019' WHERE id = 49;
INSERT INTO screen (phone_id, width, height, type) VALUES (49, 69, 157, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 50 (Samsung Galaxy A 21s)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '21s', variant = '--' WHERE id = 50;
INSERT INTO screen (phone_id, width, height, type) VALUES (50, 70, 158, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 51 (Samsung Galaxy A 23)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '23', variant = '--' WHERE id = 51;
INSERT INTO screen (phone_id, width, height, type) VALUES (51, 69, 157, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 63 (Samsung Galaxy A 33 5G)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '33', variant = '5G' WHERE id = 63;
INSERT INTO screen (phone_id, width, height, type) VALUES (63, 68, 154, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 66 (Samsung Galaxy A 34)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '34', variant = '--' WHERE id = 66;
INSERT INTO screen (phone_id, width, height, type) VALUES (66, 74, 157, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 67 (Samsung Galaxy A 35)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '35', variant = '--' WHERE id = 67;
INSERT INTO screen (phone_id, width, height, type) VALUES (67, 74, 158, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 69 (Samsung Galaxy A 36)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '36', variant = '--' WHERE id = 69;
INSERT INTO screen (phone_id, width, height, type) VALUES (69, 74, 159, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 72 (Samsung Galaxy A 37)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '37', variant = '--' WHERE id = 72;
INSERT INTO screen (phone_id, width, height, type) VALUES (72, 74, 159, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 73 (Samsung Galaxy A 51)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '51', variant = '--' WHERE id = 73;
INSERT INTO screen (phone_id, width, height, type) VALUES (73, 68, 153, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 75 (Samsung Galaxy A 52)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '52', variant = '--' WHERE id = 75;
INSERT INTO screen (phone_id, width, height, type) VALUES (75, 68, 153, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 76 (Samsung Galaxy A 53)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '53', variant = '--' WHERE id = 76;
INSERT INTO screen (phone_id, width, height, type) VALUES (76, 69, 155, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 78 (Samsung Galaxy A 54 5G)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '54', variant = '5G' WHERE id = 78;
INSERT INTO screen (phone_id, width, height, type) VALUES (78, 72, 154, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 79 (Samsung Galaxy A 57)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '57', variant = '--' WHERE id = 79;
INSERT INTO screen (phone_id, width, height, type) VALUES (79, 74, 159, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 80 (Samsung Galaxy A 71)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '71', variant = '--' WHERE id = 80;
INSERT INTO screen (phone_id, width, height, type) VALUES (80, 70, 158, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 83 (Samsung Galaxy A 72)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '72', variant = '--' WHERE id = 83;
INSERT INTO screen (phone_id, width, height, type) VALUES (83, 72, 159, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 84 (Samsung Galaxy A 80)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '80', variant = '--' WHERE id = 84;
INSERT INTO screen (phone_id, width, height, type) VALUES (84, 71, 158, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 87 (OPPO A 6 Pro)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '6', variant = 'Pro' WHERE id = 87;
INSERT INTO screen (phone_id, width, height, type) VALUES (87, 70, 153, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 88 (OPPO A 5 2025)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '5', variant = '2025' WHERE id = 88;
INSERT INTO screen (phone_id, width, height, type) VALUES (88, 70, 160, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 89 (OPPO C 53)
UPDATE phone SET brand = 'OPPO', series = 'C', model = '53', variant = '--' WHERE id = 89;
INSERT INTO screen (phone_id, width, height, type) VALUES (89, 70, 162, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 90 (OPPO A 76)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '76', variant = '--' WHERE id = 90;
INSERT INTO screen (phone_id, width, height, type) VALUES (90, 69, 157, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 92 (OPPO A 6 4G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '6', variant = '4G' WHERE id = 92;
INSERT INTO screen (phone_id, width, height, type) VALUES (92, 72, 161, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 94 (OPPO Reno 13 4G)
UPDATE phone SET brand = 'OPPO', series = 'Reno', model = '13', variant = '4G' WHERE id = 94;
INSERT INTO screen (phone_id, width, height, type) VALUES (94, 72, 155, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 95 (OPPO Reno 15)
UPDATE phone SET brand = 'OPPO', series = 'Reno', model = '15', variant = '--' WHERE id = 95;
INSERT INTO screen (phone_id, width, height, type) VALUES (95, 72, 156, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 96 (OPPO A 17)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '17', variant = '--' WHERE id = 96;
INSERT INTO screen (phone_id, width, height, type) VALUES (96, 69, 167, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 97 (OPPO A 40)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '40', variant = '--' WHERE id = 97;
INSERT INTO screen (phone_id, width, height, type) VALUES (97, 71, 160, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 99 (OPPO A 80 5G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '80', variant = '5G' WHERE id = 99;
INSERT INTO screen (phone_id, width, height, type) VALUES (99, 70, 160, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 100 (OPPO Reno 4 Z)
UPDATE phone SET brand = 'OPPO', series = 'Reno', model = '4', variant = 'Z' WHERE id = 100;
INSERT INTO screen (phone_id, width, height, type) VALUES (100, 69, 155, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 107 (OPPO A 74 4G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '74', variant = '4G' WHERE id = 107;
INSERT INTO screen (phone_id, width, height, type) VALUES (107, 67, 153, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 108 (OPPO A 94 4G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '94', variant = '4G' WHERE id = 108;
INSERT INTO screen (phone_id, width, height, type) VALUES (108, 67, 153, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 109 (OPPO A 94 5G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '94', variant = '5G' WHERE id = 109;
INSERT INTO screen (phone_id, width, height, type) VALUES (109, 67, 153, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 110 (Realme 8)
UPDATE phone SET brand = 'Realme', series = '--', model = '8', variant = '--' WHERE id = 110;
INSERT INTO screen (phone_id, width, height, type) VALUES (110, 67, 153, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 111 (Realme 8 Pro)
UPDATE phone SET brand = 'Realme', series = '--', model = '8', variant = 'Pro' WHERE id = 111;
INSERT INTO screen (phone_id, width, height, type) VALUES (111, 67, 153, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 112 (OPPO A 59 5G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '59', variant = '5G' WHERE id = 112;
INSERT INTO screen (phone_id, width, height, type) VALUES (112, 69, 152, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 113 (OPPO A 79)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '79', variant = '--' WHERE id = 113;
INSERT INTO screen (phone_id, width, height, type) VALUES (113, 70, 160, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 114 (OPPO A 98 5G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '98', variant = '5G' WHERE id = 114;
INSERT INTO screen (phone_id, width, height, type) VALUES (114, 70, 160, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 115 (OPPO A 38)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '38', variant = '--' WHERE id = 115;
INSERT INTO screen (phone_id, width, height, type) VALUES (115, 69, 157, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 116 (OPPO A 15 5G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '15', variant = '5G' WHERE id = 116;
INSERT INTO screen (phone_id, width, height, type) VALUES (116, 72, 155, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 117 (OPPO Reno 12 F)
UPDATE phone SET brand = 'OPPO', series = 'Reno', model = '12', variant = 'F' WHERE id = 117;
INSERT INTO screen (phone_id, width, height, type) VALUES (117, 70, 168, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 118 (OPPO Reno 6)
UPDATE phone SET brand = 'OPPO', series = 'Reno', model = '6', variant = '--' WHERE id = 118;
INSERT INTO screen (phone_id, width, height, type) VALUES (118, 67, 151, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 120 (OPPO C 30)
UPDATE phone SET brand = 'OPPO', series = 'C', model = '30', variant = '--' WHERE id = 120;
INSERT INTO screen (phone_id, width, height, type) VALUES (120, 69, 159, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 121 (Redmi Note 10)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '10', variant = '--' WHERE id = 121;
INSERT INTO screen (phone_id, width, height, type) VALUES (121, 70, 156, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 124 (Redmi Note 9)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '9', variant = '--' WHERE id = 124;
INSERT INTO screen (phone_id, width, height, type) VALUES (124, 70, 155, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 128 (Redmi A 2)
UPDATE phone SET brand = 'Redmi', series = 'A', model = '2', variant = '--' WHERE id = 128;
INSERT INTO screen (phone_id, width, height, type) VALUES (128, 72, 160, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 135 (Xiaomi Mi 10T)
UPDATE phone SET brand = 'Xiaomi', series = 'Mi', model = '10T', variant = '--' WHERE id = 135;
INSERT INTO screen (phone_id, width, height, type) VALUES (135, 70, 158, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 137 (Xiaomi Mi 11 Lite)
UPDATE phone SET brand = 'Xiaomi', series = 'Mi', model = '11', variant = 'Lite' WHERE id = 137;
INSERT INTO screen (phone_id, width, height, type) VALUES (137, 68, 154, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 138 (Redmi Note 15 Pro 5G)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '15', variant = 'Pro 5G' WHERE id = 138;
INSERT INTO screen (phone_id, width, height, type) VALUES (138, 73, 159, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 139 (Redmi Note 14)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '14', variant = '--' WHERE id = 139;
INSERT INTO screen (phone_id, width, height, type) VALUES (139, 70, 157, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 144 (Redmi Note 12 Pro)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '12', variant = 'Pro' WHERE id = 144;
INSERT INTO screen (phone_id, width, height, type) VALUES (144, 70, 157, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 148 (Redmi Note 12 5G)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '12', variant = '5G' WHERE id = 148;
INSERT INTO screen (phone_id, width, height, type) VALUES (148, 69, 158, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 149 (Redmi A 3)
UPDATE phone SET brand = 'Redmi', series = 'A', model = '3', variant = '--' WHERE id = 149;
INSERT INTO screen (phone_id, width, height, type) VALUES (149, 72, 164, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 151 (Redmi 9)
UPDATE phone SET brand = 'Redmi', series = '--', model = '9', variant = '--' WHERE id = 151;
INSERT INTO screen (phone_id, width, height, type) VALUES (151, 70, 155, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 153 (Redmi 12)
UPDATE phone SET brand = 'Redmi', series = '--', model = '12', variant = '--' WHERE id = 153;
INSERT INTO screen (phone_id, width, height, type) VALUES (153, 72, 164, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 154 (Redmi 13 C)
UPDATE phone SET brand = 'Redmi', series = '--', model = '13', variant = 'C' WHERE id = 154;
INSERT INTO screen (phone_id, width, height, type) VALUES (154, 73, 163, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 156 (Redmi 15 C)
UPDATE phone SET brand = 'Redmi', series = '--', model = '15', variant = 'C' WHERE id = 156;
INSERT INTO screen (phone_id, width, height, type) VALUES (156, 76, 170, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
-- --------------------------------------------------------
-- 更新手机记录 ID 157 (Redmi 15 4G)
UPDATE phone SET brand = 'Redmi', series = '--', model = '15', variant = '4G' WHERE id = 157;
INSERT INTO screen (phone_id, width, height, type) VALUES (157, 77, 170, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;

COMMIT;
-- SQL 部署脚本生成结束
