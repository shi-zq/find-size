import sys
import os
import json

def fabio_code_to_type(code_str):
    if not code_str:
        return '水滴屏'
    c = str(code_str).strip().lower()
    if c in ['u', '水滴屏']:
        return '水滴屏'
    if c in ['l', '左打孔']:
        return '左打孔'
    if c in ['c', '中打孔']:
        return '中打孔'
    if c in ['f', '全面屏']:
        return '全面屏'
    if c in ['r', '右打孔']:
        return '右打孔'
    return '水滴屏'

def escape_sql(val):
    if val is None:
        return "''"
    return str(val).replace("'", "''")

def generate_sql_from_excel(excel_path, sql_output_path):
    # Try importing openpyxl
    try:
        import openpyxl
        wb = openpyxl.load_workbook(excel_path, data_only=True)
        sheet = wb.active
        rows = list(sheet.iter_rows(values_only=True))
    except Exception as e:
        print(f"Failed to read with openpyxl ({e}), attempting basic parsing...")
        raise e

    if not rows or len(rows) < 2:
        print("Excel file is empty or has no data rows.")
        return

    headers = [str(h).strip().lower() if h else '' for h in rows[0]]

    # Map column headers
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

    # Find associati columns
    assoc_cols = [i for i, h in enumerate(headers) if 'associati' in h or i >= 9]

    sql_lines = [
        "-- ========================================================",
        "-- 📱 Supabase 数据库批量更新 SQL 脚本",
        "-- 生成原理: 依据 Excel 维护表自动生成 SQL 指令",
        "-- 使用方法: 复制全部 SQL 内容并粘贴到 Supabase SQL Editor 执行即可",
        "-- ========================================================\n",
        "BEGIN;\n"
    ]

    for row in rows[1:]:
        if not any(row):
            continue

        p_id = row[id_col] if id_col < len(row) else None
        brand = row[brand_col] if brand_col < len(row) else None
        series = row[series_col] if series_col < len(row) else '--'
        model = row[model_col] if model_col < len(row) else None
        variant = row[variant_col] if variant_col < len(row) else '--'
        nome = row[nome_col] if nome_col < len(row) else None
        screen_type_code = row[type_col] if type_col < len(row) else 'u'
        height = row[height_col] if height_col < len(row) else None
        width = row[width_col] if width_col < len(row) else None

        if not brand and not model and not nome:
            continue

        screen_type = fabio_code_to_type(screen_type_code)

        if p_id:
            try:
                p_id_int = int(p_id)
            except ValueError:
                p_id_int = None
        else:
            p_id_int = None

        if p_id_int:
            # Generate UPDATE statements
            sql_lines.append(f"-- --------------------------------------------------------")
            sql_lines.append(f"-- 更新手机 ID {p_id_int} ({nome or brand or ''})")

            if brand and model:
                sql_lines.append(
                    f"UPDATE phone SET brand = '{escape_sql(brand)}', series = '{escape_sql(series or '--')}', "
                    f"model = '{escape_sql(model)}', variant = '{escape_sql(variant or '--')}' WHERE id = {p_id_int};"
                )

            if height and width:
                sql_lines.append(
                    f"INSERT INTO screen (phone_id, width, height, type) VALUES ({p_id_int}, {int(width)}, {int(height)}, '{escape_sql(screen_type)}') "
                    f"ON CONFLICT (phone_id) DO UPDATE SET width = EXCLUDED.width, height = EXCLUDED.height, type = EXCLUDED.type;"
                )
        else:
            # Generate INSERT statement for NEW phone
            calc_nome = nome or f"{brand or ''} {series or ''} {model or ''} {variant or ''}".strip()
            sql_lines.append(f"-- --------------------------------------------------------")
            sql_lines.append(f"-- 新增手机: {calc_nome}")
            sql_lines.append(
                f"WITH new_phone AS ("
                f"INSERT INTO phone (brand, series, model, variant) VALUES ("
                f"'{escape_sql(brand or '未知')}', '{escape_sql(series or '--')}', '{escape_sql(model or 'Standard')}', '{escape_sql(variant or '--')}') "
                f"RETURNING id"
                f") "
                f"INSERT INTO screen (phone_id, width, height, type) "
                f"SELECT id, {int(width or 0)}, {int(height or 0)}, '{escape_sql(screen_type)}' FROM new_phone;"
            )

    sql_lines.append("\nCOMMIT;")
    sql_lines.append("-- SQL 部署脚本结束\n")

    with open(sql_output_path, 'w', encoding='utf-8') as f:
        f.write('\n'.join(sql_lines))

    print(f"✅ SQL 脚本生成成功！文件存放在: {sql_output_path}")

if __name__ == '__main__':
    excel_file = sys.argv[1] if len(sys.argv) > 1 else '手机膜_Supabase维护表.xlsx'
    sql_file = sys.argv[2] if len(sys.argv) > 2 else 'update_supabase.sql'

    if not os.path.exists(excel_file):
        print(f"Error: Excel file '{excel_file}' not found.")
        sys.exit(1)

    generate_sql_from_excel(excel_file, sql_file)
