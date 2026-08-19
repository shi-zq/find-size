import os
import sys
import json
import urllib.request

# Ensure UTF-8 output encoding for Windows console
if sys.platform == 'win32':
    sys.stdout.reconfigure(encoding='utf-8')
    sys.stderr.reconfigure(encoding='utf-8')

# Screen type mapping: Chinese type <-> Fabio code
def type_to_code(type_str):
    if not type_str:
        return 'u'
    s = str(type_str).strip().lower()
    if '水滴' in s or s == 'u' or 'notch' in s:
        return 'u'
    if '左打孔' in s or s == 'l' or 'left' in s:
        return 'l'
    if '中打孔' in s or s == 'c' or 'center' in s:
        return 'c'
    if '全面屏' in s or s == 'f' or 'full' in s:
        return 'f'
    if '右打孔' in s or s == 'r' or 'right' in s:
        return 'r'
    return 'u'

def fetch_supabase_films():
    url = os.environ.get('SUPABASE_URL', '').strip().strip("'\"")
    key = os.environ.get('SUPABASE_KEY', '').strip().strip("'\"")

    if not url or not key:
        # Try reading .env manually
        if os.path.exists('.env'):
            with open('.env', 'r', encoding='utf-8') as f:
                for line in f:
                    line = line.strip()
                    if line.startswith('SUPABASE_URL='):
                        url = line.split('=', 1)[1].strip().strip("'\"")
                    elif line.startswith('SUPABASE_KEY='):
                        key = line.split('=', 1)[1].strip().strip("'\"")

    if not url or not key:
        raise ValueError("SUPABASE_URL or SUPABASE_KEY missing in environment or .env file.")

    # Fetch phone, screen, associate tables via REST API (limit=5000 to avoid postgrest default truncation)
    headers = {"apikey": key, "Authorization": f"Bearer {key}"}
    req_phone = urllib.request.Request(f"{url}/rest/v1/phone?select=*&order=id.asc&limit=5000", headers=headers)
    req_screen = urllib.request.Request(f"{url}/rest/v1/screen?select=*&limit=5000", headers=headers)
    req_assoc = urllib.request.Request(f"{url}/rest/v1/associate?select=*&limit=5000", headers=headers)

    with urllib.request.urlopen(req_phone) as resp:
        phones = json.loads(resp.read().decode('utf-8'))
    with urllib.request.urlopen(req_screen) as resp:
        screens = json.loads(resp.read().decode('utf-8'))
    with urllib.request.urlopen(req_assoc) as resp:
        associates = json.loads(resp.read().decode('utf-8'))

    screens_map = {s['phone_id']: s for s in screens}
    assoc_set = {a['compatible_phone_id'] for a in associates}

    phones_map = {}
    for p in phones:
        full_name = p['brand']
        if p.get('series') and p['series'] != '--':
            full_name += f" {p['series']}"
        full_name += f" {p['model']}"
        if p.get('variant') and p['variant'] != '--':
            full_name += f" {p['variant']}"

        s = screens_map.get(p['id'])
        phones_map[p['id']] = {
            'id': p['id'],
            'brand': p['brand'],
            'series': p['series'],
            'model': p['model'],
            'variant': p['variant'],
            'fullName': full_name,
            'isPrimary': p['id'] not in assoc_set,
            'screen': s if s else {'width': 0, 'height': 0, 'type': '水滴屏'},
            'compatibles': []
        }

    for a in associates:
        primary = phones_map.get(a['phone_id'])
        compat = phones_map.get(a['compatible_phone_id'])
        if primary and compat:
            primary['compatibles'].append(compat)

    return list(phones_map.values())

def export_excel(output_filename='手机膜_Supabase维护表.xlsx'):
    data = fetch_supabase_films()
    import openpyxl

    wb = openpyxl.Workbook()
    ws = wb.active
    ws.title = "手机膜汇总"

    # Find max compatibles
    max_compat = 0
    primary_items = [item for item in data if item['isPrimary']]
    for item in primary_items:
        if len(item['compatibles']) > max_compat:
            max_compat = len(item['compatibles'])

    headers = ['id', 'brand', 'series', 'model', 'variant', 'nome', 'type', 'height', 'width']
    for i in range(1, max_compat + 1):
        headers.append(f"associati_{i}")

    ws.append(headers)

    for item in primary_items:
        row = [
            item['id'],
            item['brand'],
            item['series'],
            item['model'],
            item['variant'],
            item['fullName'],
            type_to_code(item['screen'].get('type')),
            item['screen'].get('height', ''),
            item['screen'].get('width', ''),
        ]
        for c in item['compatibles']:
            row.append(c['fullName'])
        ws.append(row)

    wb.save(output_filename)
    print(f"[OK] Python successfully exported Supabase data to Excel: {output_filename}")

if __name__ == '__main__':
    export_excel()
