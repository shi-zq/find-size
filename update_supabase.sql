-- ========================================================
-- 📱 Supabase 数据库批量更新 SQL 脚本
-- 生成原理: 依据 Excel 维护表自动生成 phone / screen / associate 指令
-- 使用方法: 复制全部 SQL 内容并粘贴到 Supabase SQL Editor 执行即可
-- ========================================================

BEGIN;

-- --------------------------------------------------------
-- 更新手机 ID 1 (Samsung Galaxy A 02s)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '02s', variant = '--' WHERE id = 1;
INSERT INTO screen (phone_id, width, height, type) VALUES (1, 74, 158, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 1;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 1, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy A 32 5G', 'Samsung Galaxy A 42', 'Samsung Galaxy A 22 5G', 'Samsung Galaxy A 03s', 'Realme C 35', 'Realme C 30', 'Realme C 25 Y', 'Realme C 25', 'Realme C 21', 'Realme C 11', 'Honor 90 Lite', 'Honor X 8a', 'Honor X 8')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 15 (Samsung Galaxy A 05)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '05', variant = '--' WHERE id = 15;
INSERT INTO screen (phone_id, width, height, type) VALUES (15, 71, 162, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 15;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 15, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy A 06', 'Samsung Galaxy A 05s', 'Realme C 53')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 19 (Samsung Galaxy A 10)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '10', variant = '--' WHERE id = 19;
INSERT INTO screen (phone_id, width, height, type) VALUES (19, 68, 148, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 19;
-- --------------------------------------------------------
-- 更新手机 ID 20 (Samsung Galaxy A 11)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '11', variant = '--' WHERE id = 20;
INSERT INTO screen (phone_id, width, height, type) VALUES (20, 69, 155, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 20;
-- --------------------------------------------------------
-- 更新手机 ID 21 (Samsung Galaxy A 13 5G)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '13', variant = '5G' WHERE id = 21;
INSERT INTO screen (phone_id, width, height, type) VALUES (21, 69, 157, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 21;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 21, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy A 13 4G', 'Samsung Galaxy A 70 2019', 'Samsung Galaxy A 70', 'OPPO A 9', 'OPPO A 5 2020', 'OPPO A 15', 'OPPO A 16')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 29 (Samsung Galaxy A 14)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '14', variant = '--' WHERE id = 29;
INSERT INTO screen (phone_id, width, height, type) VALUES (29, 72, 162, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 29;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 29, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy A 14 5G')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 31 (Samsung Galaxy A 15)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '15', variant = '--' WHERE id = 31;
INSERT INTO screen (phone_id, width, height, type) VALUES (31, 72, 156, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 31;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 31, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy A 25')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 33 (Samsung Galaxy A 16)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '16', variant = '--' WHERE id = 33;
INSERT INTO screen (phone_id, width, height, type) VALUES (33, 74, 161, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 33;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 33, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy A 26', 'Samsung Galaxy A 17')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 36 (Samsung Galaxy A 20 2019)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '20', variant = '2019' WHERE id = 36;
INSERT INTO screen (phone_id, width, height, type) VALUES (36, 68, 152, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 36;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 36, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy A 22 4G', 'Samsung Galaxy A 50', 'Samsung Galaxy A 31', 'Samsung Galaxy M 31', 'Samsung Galaxy M 30s', 'Samsung Galaxy M 21', 'Samsung Galaxy A 30', 'Samsung Galaxy A 30s', 'Samsung Galaxy A 32 4G', 'Huawei Y 6p', 'Honor 9a')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 48 (Samsung Galaxy A 20e)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '20e', variant = '--' WHERE id = 48;
INSERT INTO screen (phone_id, width, height, type) VALUES (48, 63, 140, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 48;
-- --------------------------------------------------------
-- 更新手机 ID 49 (Samsung Galaxy A 20e 2019)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '20e', variant = '2019' WHERE id = 49;
INSERT INTO screen (phone_id, width, height, type) VALUES (49, 69, 157, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 49;
-- --------------------------------------------------------
-- 更新手机 ID 50 (Samsung Galaxy A 21s)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '21s', variant = '--' WHERE id = 50;
INSERT INTO screen (phone_id, width, height, type) VALUES (50, 70, 158, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 50;
-- --------------------------------------------------------
-- 更新手机 ID 51 (Samsung Galaxy A 23)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '23', variant = '--' WHERE id = 51;
INSERT INTO screen (phone_id, width, height, type) VALUES (51, 69, 157, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 51;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 51, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Redmi Note 11 Pro', 'Redmi Note 11 Pro+', 'Redmi Note 9 S', 'Redmi Note 9 Pro', 'Redmi Note 10 Pro', 'Redmi Note 9 Pro 5G', 'Xiaomi Mi 10T Lite', 'Xiaomi Mi 11T', 'Xiaomi Mi 11T Pro', 'Xiaomi Mi 11i 5G', 'Huawei P Smart 2021')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 63 (Samsung Galaxy A 33 5G)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '33', variant = '5G' WHERE id = 63;
INSERT INTO screen (phone_id, width, height, type) VALUES (63, 68, 154, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 63;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 63, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('OPPO Reno 3', 'OPPO A 91')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 66 (Samsung Galaxy A 34)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '34', variant = '--' WHERE id = 66;
INSERT INTO screen (phone_id, width, height, type) VALUES (66, 74, 157, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 66;
-- --------------------------------------------------------
-- 更新手机 ID 67 (Samsung Galaxy A 35)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '35', variant = '--' WHERE id = 67;
INSERT INTO screen (phone_id, width, height, type) VALUES (67, 74, 158, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 67;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 67, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy A 55')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 69 (Samsung Galaxy A 36)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '36', variant = '--' WHERE id = 69;
INSERT INTO screen (phone_id, width, height, type) VALUES (69, 74, 159, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 69;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 69, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy S 24 FE', 'Samsung Galaxy A 56')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 72 (Samsung Galaxy A 37)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '37', variant = '--' WHERE id = 72;
INSERT INTO screen (phone_id, width, height, type) VALUES (72, 74, 159, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 72;
-- --------------------------------------------------------
-- 更新手机 ID 73 (Samsung Galaxy A 51)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '51', variant = '--' WHERE id = 73;
INSERT INTO screen (phone_id, width, height, type) VALUES (73, 68, 153, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 73;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 73, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Redmi Note 11')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 75 (Samsung Galaxy A 52)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '52', variant = '--' WHERE id = 75;
INSERT INTO screen (phone_id, width, height, type) VALUES (75, 68, 153, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 75;
-- --------------------------------------------------------
-- 更新手机 ID 76 (Samsung Galaxy A 53)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '53', variant = '--' WHERE id = 76;
INSERT INTO screen (phone_id, width, height, type) VALUES (76, 69, 155, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 76;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 76, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy S 20 FE')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 78 (Samsung Galaxy A 54 5G)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '54', variant = '5G' WHERE id = 78;
INSERT INTO screen (phone_id, width, height, type) VALUES (78, 72, 154, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 78;
-- --------------------------------------------------------
-- 更新手机 ID 79 (Samsung Galaxy A 57)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '57', variant = '--' WHERE id = 79;
INSERT INTO screen (phone_id, width, height, type) VALUES (79, 74, 159, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 79;
-- --------------------------------------------------------
-- 更新手机 ID 80 (Samsung Galaxy A 71)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '71', variant = '--' WHERE id = 80;
INSERT INTO screen (phone_id, width, height, type) VALUES (80, 70, 158, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 80;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 80, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy S 10 Lite', 'Samsung Galaxy Note 10 Lite')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 83 (Samsung Galaxy A 72)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '72', variant = '--' WHERE id = 83;
INSERT INTO screen (phone_id, width, height, type) VALUES (83, 72, 159, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 83;
-- --------------------------------------------------------
-- 更新手机 ID 84 (Samsung Galaxy A 80)
UPDATE phone SET brand = 'Samsung', series = 'Galaxy A', model = '80', variant = '--' WHERE id = 84;
INSERT INTO screen (phone_id, width, height, type) VALUES (84, 71, 158, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 84;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 84, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Samsung Galaxy A 90', 'Huawei P Smart Z')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 87 (OPPO A 6 Pro)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '6', variant = 'Pro' WHERE id = 87;
INSERT INTO screen (phone_id, width, height, type) VALUES (87, 70, 153, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 87;
-- --------------------------------------------------------
-- 更新手机 ID 88 (OPPO A 5 2025)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '5', variant = '2025' WHERE id = 88;
INSERT INTO screen (phone_id, width, height, type) VALUES (88, 70, 160, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 88;
-- --------------------------------------------------------
-- 更新手机 ID 89 (OPPO C 53)
UPDATE phone SET brand = 'OPPO', series = 'C', model = '53', variant = '--' WHERE id = 89;
INSERT INTO screen (phone_id, width, height, type) VALUES (89, 70, 162, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 89;
-- --------------------------------------------------------
-- 更新手机 ID 90 (OPPO A 76)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '76', variant = '--' WHERE id = 90;
INSERT INTO screen (phone_id, width, height, type) VALUES (90, 69, 157, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 90;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 90, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('OPPO A 96')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 92 (OPPO A 6 4G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '6', variant = '4G' WHERE id = 92;
INSERT INTO screen (phone_id, width, height, type) VALUES (92, 72, 161, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 92;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 92, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('OPPO A 6 5G')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 94 (OPPO Reno 13 4G)
UPDATE phone SET brand = 'OPPO', series = 'Reno', model = '13', variant = '4G' WHERE id = 94;
INSERT INTO screen (phone_id, width, height, type) VALUES (94, 72, 155, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 94;
-- --------------------------------------------------------
-- 更新手机 ID 95 (OPPO Reno 15)
UPDATE phone SET brand = 'OPPO', series = 'Reno', model = '15', variant = '--' WHERE id = 95;
INSERT INTO screen (phone_id, width, height, type) VALUES (95, 72, 156, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 95;
-- --------------------------------------------------------
-- 更新手机 ID 96 (OPPO A 17)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '17', variant = '--' WHERE id = 96;
INSERT INTO screen (phone_id, width, height, type) VALUES (96, 69, 167, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 96;
-- --------------------------------------------------------
-- 更新手机 ID 97 (OPPO A 40)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '40', variant = '--' WHERE id = 97;
INSERT INTO screen (phone_id, width, height, type) VALUES (97, 71, 160, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 97;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 97, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('OPPO A 80')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 99 (OPPO A 80 5G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '80', variant = '5G' WHERE id = 99;
INSERT INTO screen (phone_id, width, height, type) VALUES (99, 70, 160, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 99;
-- --------------------------------------------------------
-- 更新手机 ID 100 (OPPO Reno 4 Z)
UPDATE phone SET brand = 'OPPO', series = 'Reno', model = '4', variant = 'Z' WHERE id = 100;
INSERT INTO screen (phone_id, width, height, type) VALUES (100, 69, 155, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 100;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 100, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('OPPO A 92s', 'OPPO A 53', 'OPPO A 32', 'OPPO A 53s', 'OPPO A 57')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 107 (OPPO A 74 4G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '74', variant = '4G' WHERE id = 107;
INSERT INTO screen (phone_id, width, height, type) VALUES (107, 67, 153, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 107;
-- --------------------------------------------------------
-- 更新手机 ID 108 (OPPO A 94 4G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '94', variant = '4G' WHERE id = 108;
INSERT INTO screen (phone_id, width, height, type) VALUES (108, 67, 153, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 108;
-- --------------------------------------------------------
-- 更新手机 ID 109 (OPPO A 94 5G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '94', variant = '5G' WHERE id = 109;
INSERT INTO screen (phone_id, width, height, type) VALUES (109, 67, 153, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 109;
-- --------------------------------------------------------
-- 更新手机 ID 110 (Realme 8)
UPDATE phone SET brand = 'Realme', series = '--', model = '8', variant = '--' WHERE id = 110;
INSERT INTO screen (phone_id, width, height, type) VALUES (110, 67, 153, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 110;
-- --------------------------------------------------------
-- 更新手机 ID 111 (Realme 8 Pro)
UPDATE phone SET brand = 'Realme', series = '--', model = '8', variant = 'Pro' WHERE id = 111;
INSERT INTO screen (phone_id, width, height, type) VALUES (111, 67, 153, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 111;
-- --------------------------------------------------------
-- 更新手机 ID 112 (OPPO A 59 5G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '59', variant = '5G' WHERE id = 112;
INSERT INTO screen (phone_id, width, height, type) VALUES (112, 69, 152, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 112;
-- --------------------------------------------------------
-- 更新手机 ID 113 (OPPO A 79)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '79', variant = '--' WHERE id = 113;
INSERT INTO screen (phone_id, width, height, type) VALUES (113, 70, 160, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 113;
-- --------------------------------------------------------
-- 更新手机 ID 114 (OPPO A 98 5G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '98', variant = '5G' WHERE id = 114;
INSERT INTO screen (phone_id, width, height, type) VALUES (114, 70, 160, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 114;
-- --------------------------------------------------------
-- 更新手机 ID 115 (OPPO A 38)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '38', variant = '--' WHERE id = 115;
INSERT INTO screen (phone_id, width, height, type) VALUES (115, 69, 157, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 115;
-- --------------------------------------------------------
-- 更新手机 ID 116 (OPPO A 15 5G)
UPDATE phone SET brand = 'OPPO', series = 'A', model = '15', variant = '5G' WHERE id = 116;
INSERT INTO screen (phone_id, width, height, type) VALUES (116, 72, 155, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 116;
-- --------------------------------------------------------
-- 更新手机 ID 117 (OPPO Reno 12 F)
UPDATE phone SET brand = 'OPPO', series = 'Reno', model = '12', variant = 'F' WHERE id = 117;
INSERT INTO screen (phone_id, width, height, type) VALUES (117, 70, 168, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 117;
-- --------------------------------------------------------
-- 更新手机 ID 118 (OPPO Reno 6)
UPDATE phone SET brand = 'OPPO', series = 'Reno', model = '6', variant = '--' WHERE id = 118;
INSERT INTO screen (phone_id, width, height, type) VALUES (118, 67, 151, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 118;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 118, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('OPPO Find X 3 Lite')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 120 (OPPO C 30)
UPDATE phone SET brand = 'OPPO', series = 'C', model = '30', variant = '--' WHERE id = 120;
INSERT INTO screen (phone_id, width, height, type) VALUES (120, 69, 159, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 120;
-- --------------------------------------------------------
-- 更新手机 ID 121 (Redmi Note 10)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '10', variant = '--' WHERE id = 121;
INSERT INTO screen (phone_id, width, height, type) VALUES (121, 70, 156, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 121;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 121, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Redmi Note 10 5G', 'Xiaomi Mi 12 Lite')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 124 (Redmi Note 9)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '9', variant = '--' WHERE id = 124;
INSERT INTO screen (phone_id, width, height, type) VALUES (124, 70, 155, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 124;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 124, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Redmi Note 9 T 5G', 'Redmi Note 9 5G')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 128 (Redmi A 2)
UPDATE phone SET brand = 'Redmi', series = 'A', model = '2', variant = '--' WHERE id = 128;
INSERT INTO screen (phone_id, width, height, type) VALUES (128, 72, 160, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 128;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 128, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Redmi A 2+', 'Redmi A 1', 'Redmi A 1+', 'Redmi 10 A', 'Redmi 9 A', 'Redmi 9 C')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 135 (Xiaomi Mi 10T)
UPDATE phone SET brand = 'Xiaomi', series = 'Mi', model = '10T', variant = '--' WHERE id = 135;
INSERT INTO screen (phone_id, width, height, type) VALUES (135, 70, 158, '左打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 135;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 135, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Xiaomi Mi 10T Pro')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 137 (Xiaomi Mi 11 Lite)
UPDATE phone SET brand = 'Xiaomi', series = 'Mi', model = '11', variant = 'Lite' WHERE id = 137;
INSERT INTO screen (phone_id, width, height, type) VALUES (137, 68, 154, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 137;
-- --------------------------------------------------------
-- 更新手机 ID 138 (Redmi Note 15 Pro 5G)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '15', variant = 'Pro 5G' WHERE id = 138;
INSERT INTO screen (phone_id, width, height, type) VALUES (138, 73, 159, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 138;
-- --------------------------------------------------------
-- 更新手机 ID 139 (Redmi Note 14)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '14', variant = '--' WHERE id = 139;
INSERT INTO screen (phone_id, width, height, type) VALUES (139, 70, 157, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 139;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 139, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Redmi Note 14 5G', 'Redmi Note 13', 'Redmi Note 13 Pro', 'OPPO Reno 11 F')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 144 (Redmi Note 12 Pro)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '12', variant = 'Pro' WHERE id = 144;
INSERT INTO screen (phone_id, width, height, type) VALUES (144, 70, 157, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 144;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 144, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Redmi Note 12 Pro+', 'Xiaomi Mi 12T', 'Xiaomi Mi 12T Pro')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 148 (Redmi Note 12 5G)
UPDATE phone SET brand = 'Redmi', series = 'Note', model = '12', variant = '5G' WHERE id = 148;
INSERT INTO screen (phone_id, width, height, type) VALUES (148, 69, 158, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 148;
-- --------------------------------------------------------
-- 更新手机 ID 149 (Redmi A 3)
UPDATE phone SET brand = 'Redmi', series = 'A', model = '3', variant = '--' WHERE id = 149;
INSERT INTO screen (phone_id, width, height, type) VALUES (149, 72, 164, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 149;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 149, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Redmi 10 C', 'Redmi 12 C')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 151 (Redmi 9)
UPDATE phone SET brand = 'Redmi', series = '--', model = '9', variant = '--' WHERE id = 151;
INSERT INTO screen (phone_id, width, height, type) VALUES (151, 70, 155, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 151;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 151, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Redmi 9 T')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 153 (Redmi 12)
UPDATE phone SET brand = 'Redmi', series = '--', model = '12', variant = '--' WHERE id = 153;
INSERT INTO screen (phone_id, width, height, type) VALUES (153, 72, 164, '中打孔') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 153;
-- --------------------------------------------------------
-- 更新手机 ID 154 (Redmi 13 C)
UPDATE phone SET brand = 'Redmi', series = '--', model = '13', variant = 'C' WHERE id = 154;
INSERT INTO screen (phone_id, width, height, type) VALUES (154, 73, 163, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 154;
INSERT INTO associate (phone_id, compatible_phone_id)
SELECT 154, id FROM phone
WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ('Honor X 7a')
ON CONFLICT DO NOTHING;
-- --------------------------------------------------------
-- 更新手机 ID 156 (Redmi 15 C)
UPDATE phone SET brand = 'Redmi', series = '--', model = '15', variant = 'C' WHERE id = 156;
INSERT INTO screen (phone_id, width, height, type) VALUES (156, 76, 170, '水滴屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 156;
-- --------------------------------------------------------
-- 更新手机 ID 157 (Redmi 15 4G)
UPDATE phone SET brand = 'Redmi', series = '--', model = '15', variant = '4G' WHERE id = 157;
INSERT INTO screen (phone_id, width, height, type) VALUES (157, 77, 170, '全面屏') ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;
DELETE FROM associate WHERE phone_id = 157;

COMMIT;
-- SQL 部署脚本结束
