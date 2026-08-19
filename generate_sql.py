import sys
import os
import json

if sys.platform == 'win32':
    sys.stdout.reconfigure(encoding='utf-8')
    sys.stderr.reconfigure(encoding='utf-8')

def fabio_code_to_type(code_str):
    if not code_str:
        return '水滴屏'
    c = str(code_str).strip().lower()
    if c in ['u', '水滴屏', 'notch']:
        return '水滴屏'
    if c in ['l', '左打孔', 'left']:
        return '左打孔'
    if c in ['c', '中打孔', 'center']:
        return '中打孔'
    if c in ['f', '全面屏', 'full']:
        return '全面屏'
    if c in ['r', '右打孔', 'right']:
        return '右打孔'
    return '水滴屏'

def escape_sql(val):
    if val is None:
        return "''"
    return str(val).replace("'", "''")

def safe_int(val, default=0):
    if val is None or val == '':
        return default
    try:
        return int(round(float(str(val).strip())))
    except (ValueError, TypeError):
        return default

def generate_sql_from_excel(excel_path, sql_output_path):
    try:
        import openpyxl
        wb = openpyxl.load_workbook(excel_path, data_only=True)
        sheet = wb.active
        rows = list(sheet.iter_rows(values_only=True))
    except Exception as e:
        print(f"Failed to read with openpyxl: {e}")
        raise e

    if not rows or len(rows) < 2:
        print("Excel file is empty or has no data rows.")
        return

    headers = [str(h).strip().lower() if h else '' for h in rows[0]]
    col_map = {h: i for i, h in enumerate(headers)}

    id_col = col_map.get('id', 0)
    brand_col = col_map.get('brand', 1)
    series_col = col_map.get('series', 2)
    model_col = col_map.get('model', 3)
    variant_col = col_map.get('variant', 4)
    nome_col = col_map.get('nome', 5)
    type_col = col_map.get('type', 6)
    height_col = col_map.get('height', 7)
    width_col = col_map.get('width', 8)

    # 动态捕获所有关联型号列 (associati_1, associati_2, ...)
    associati_cols = [i for i, h in enumerate(headers) if h.startswith('associati')]

    sql_lines = [
        "-- ========================================================",
        "-- 📱 Supabase 数据库批量更新 SQL 脚本",
        "-- 生成原理: 依据 Excel 维护表自动生成 phone / screen / associate 指令",
        "-- 使用方法: 复制全部 SQL 内容并粘贴到 Supabase SQL Editor 执行即可",
        "-- ========================================================\n",
        "BEGIN;\n"
    ]

    for row in rows[1:]:
        if not any(row):
            continue

        p_id = row[id_col] if id_col < len(row) else None
        brand = str(row[brand_col]).strip() if brand_col < len(row) and row[brand_col] is not None else None
        series = str(row[series_col]).strip() if series_col < len(row) and row[series_col] is not None else '--'
        if not series:
            series = '--'
        model = str(row[model_col]).strip() if model_col < len(row) and row[model_col] is not None else None
        variant = str(row[variant_col]).strip() if variant_col < len(row) and row[variant_col] is not None else '--'
        if not variant:
            variant = '--'
        nome = str(row[nome_col]).strip() if nome_col < len(row) and row[nome_col] is not None else None
        screen_type_code = row[type_col] if type_col < len(row) else 'u'
        height = row[height_col] if height_col < len(row) else None
        width = row[width_col] if width_col < len(row) else None

        # 收集本行所有填写的通用关联型号
        compat_names = []
        for col_idx in associati_cols:
            if col_idx < len(row) and row[col_idx]:
                val = str(row[col_idx]).strip()
                if val and val != '--':
                    compat_names.append(val)

        if not brand and not model and not nome:
            continue

        screen_type = fabio_code_to_type(screen_type_code)
        safe_h = safe_int(height, 0)
        safe_w = safe_int(width, 0)

        if p_id:
            try:
                p_id_int = int(p_id)
            except ValueError:
                p_id_int = None
        else:
            p_id_int = None

        if p_id_int:
            calc_nome = nome or f"{brand or ''} {series or ''} {model or ''} {variant or ''}".replace('--', '').strip()
            sql_lines.append(f"-- --------------------------------------------------------")
            sql_lines.append(f"-- 更新手机 ID {p_id_int} ({calc_nome})")

            if brand and model:
                sql_lines.append(
                    f"UPDATE phone SET brand = '{escape_sql(brand)}', series = '{escape_sql(series)}', "
                    f"model = '{escape_sql(model)}', variant = '{escape_sql(variant)}' WHERE id = {p_id_int};"
                )

            if safe_h > 0 or safe_w > 0:
                sql_lines.append(
                    f"INSERT INTO screen (phone_id, width, height, type) VALUES ({p_id_int}, {safe_w}, {safe_h}, '{escape_sql(screen_type)}') "
                    f"ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;"
                )

            # 同步 associate 关联表
            sql_lines.append(f"DELETE FROM associate WHERE phone_id = {p_id_int};")
            if compat_names:
                escaped_list = ", ".join([f"'{escape_sql(name)}'" for name in compat_names])
                sql_lines.append(
                    f"INSERT INTO associate (phone_id, compatible_phone_id)\n"
                    f"SELECT {p_id_int}, id FROM phone\n"
                    f"WHERE trim(brand || ' ' || (CASE WHEN series != '--' AND series != '' THEN series || ' ' ELSE '' END) || model || (CASE WHEN variant != '--' AND variant != '' THEN ' ' || variant ELSE '' END)) IN ({escaped_list})\n"
                    f"ON CONFLICT DO NOTHING;"
                )
        else:
            calc_nome = nome or f"{brand or ''} {series or ''} {model or ''} {variant or ''}".replace('--', '').strip()
            sql_lines.append(f"-- --------------------------------------------------------")
            sql_lines.append(f"-- 新增手机: {calc_nome}")
            
            if compat_names:
                escaped_list = ", ".join([f"'{escape_sql(name)}'" for name in compat_names])
                sql_lines.append(
                    f"WITH new_phone AS (\n"
                    f"  INSERT INTO phone (brand, series, model, variant)\n"
                    f"  VALUES ('{escape_sql(brand or '未知')}', '{escape_sql(series)}', '{escape_sql(model or 'Standard')}', '{escape_sql(variant)}')\n"
                    f"  RETURNING id\n"
                    f"),\n"
                    f"new_screen AS (\n"
                    f"  INSERT INTO screen (phone_id, width, height, type)\n"
                    f"  SELECT id, {safe_w}, {safe_h}, '{escape_sql(screen_type)}' FROM new_phone\n"
                    f")\n"
                    f"INSERT INTO associate (phone_id, compatible_phone_id)\n"
                    f"SELECT np.id, p.id FROM new_phone np\n"
                    f"CROSS JOIN phone p\n"
                    f"WHERE trim(p.brand || ' ' || (CASE WHEN p.series != '--' AND p.series != '' THEN p.series || ' ' ELSE '' END) || p.model || (CASE WHEN p.variant != '--' AND p.variant != '' THEN ' ' || p.variant ELSE '' END)) IN ({escaped_list})\n"
                    f"ON CONFLICT DO NOTHING;"
                )
            else:
                sql_lines.append(
                    f"WITH new_phone AS (\n"
                    f"  INSERT INTO phone (brand, series, model, variant)\n"
                    f"  VALUES ('{escape_sql(brand or '未知')}', '{escape_sql(series)}', '{escape_sql(model or 'Standard')}', '{escape_sql(variant)}')\n"
                    f"  RETURNING id\n"
                    f")\n"
                    f"INSERT INTO screen (phone_id, width, height, type)\n"
                    f"SELECT id, {safe_w}, {safe_h}, '{escape_sql(screen_type)}' FROM new_phone;"
                )

    sql_lines.append("\nCOMMIT;")
    sql_lines.append("-- SQL 部署脚本结束\n")

    with open(sql_output_path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(sql_lines))

    print(f"[OK] SQL script successfully generated at: {sql_output_path}")

if __name__ == '__main__':
    excel_file = sys.argv[1] if len(sys.argv) > 1 else '手机膜_Supabase维护表.xlsx'
    sql_file = sys.argv[2] if len(sys.argv) > 2 else 'update_supabase.sql'

    if not os.path.exists(excel_file):
        print(f"Error: Excel file '{excel_file}' not found.")
        sys.exit(1)

    generate_sql_from_excel(excel_file, sql_file)
