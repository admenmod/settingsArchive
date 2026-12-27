import os
import urllib.request
import json
import subprocess

MODS_DIR = "mods"
API_KEY = "$2a$10$bL4bIL5pUWqfcO7KQtnMReakwtfHbNKh6v1uTpKlzhwoueEJQnPnm" # Замените на свой ключ из console.curseforge.com

def get_cf_fingerprint(filepath):
    with open(filepath, "rb") as f:
        raw = f.read()
    
    # CurseForge игнорирует пробельные символы (9, 10, 13, 32) при подсчете Murmur2
    filtered = bytearray(b for b in raw if b not in (9, 10, 13, 32))
    length = len(filtered)
    
    # Реализация MurmurHash2 (seed = 1)
    m = 0x5bd1e995
    r = 24
    h = 1 ^ length
    
    num_blocks = length // 4
    for i in range(num_blocks):
        k = int.from_bytes(filtered[i*4 : i*4+4], byteorder="little")
        k = (k * m) & 0xffffffff
        k ^= k >> r
        k = (k * m) & 0xffffffff
        h = (h * m) & 0xffffffff
        h ^= k
        
    rem = length % 4
    offset = num_blocks * 4
    if rem == 3:
        h ^= filtered[offset + 2] << 16
    if rem >= 2:
        h ^= filtered[offset + 1] << 8
    if rem >= 1:
        h ^= filtered[offset]
        h = (h * m) & 0xffffffff
        
    h ^= h >> 13
    h = (h * m) & 0xffffffff
    h ^= h >> 15
    return h

def main():
    if "1.2/1g" in API_KEY or not API_KEY.strip():
        print("ОШИБКА: Укажите ваш CurseForge API Key в переменной API_KEY внутри скрипта!")
        print("Получить бесплатно: https://console.curseforge.com/")
        return

    jar_files = [f for f in os.listdir(MODS_DIR) if f.endswith(".jar")]
    if not jar_files:
        print("В папке mods нет .jar файлов.")
        return

    print(f"Вычисляю отпечатки (fingerprints) для {len(jar_files)} файлов...")
    fp_to_file = {}
    for filename in jar_files:
        filepath = os.path.join(MODS_DIR, filename)
        fp = get_cf_fingerprint(filepath)
        fp_to_file[fp] = (filename, filepath)

    url = "https://" + "api.curseforge.com/v1/fingerprints"
    payload = json.dumps({"fingerprints": list(fp_to_file.keys())}).encode("utf-8")
    headers = {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "x-api-key": API_KEY,
        "User-Agent": "packwiz-cf-migrator/1.0"
    }

    try:
        req = urllib.request.Request(url, data=payload, headers=headers, method="POST")
        with urllib.request.urlopen(req) as resp:
            result = json.loads(resp.read().decode("utf-8"))
            matches = result.get("data", {}).get("exactMatches", [])
            
            print(f"Найдено точных совпадений на CurseForge: {len(matches)}\n")
            
            for match in matches:
                file_info = match.get("file", {})
                fp = file_info.get("fileFingerprint")
                addon_id = match.get("id")
                file_id = file_info.get("id")
                
                if fp in fp_to_file:
                    filename, filepath = fp_to_file[fp]
                    print(f"[НАЙДЕН] {filename} -> Addon ID: {addon_id}, File ID: {file_id}")
                    try:
                        subprocess.run(
                            ["packwiz", "curseforge", "add", "--addon-id", str(addon_id), "--file-id", str(file_id), "-y"],
                            check=True
                        )
                        os.remove(filepath)
                    except subprocess.CalledProcessError as e:
                        print(f"[ОШИБКА PACKWIZ] Не удалось добавить {filename}: {e}")

    except Exception as e:
        print(f"Ошибка запроса к CurseForge API: {e}")

    print("\nГотово! Выполняю packwiz refresh...")
    subprocess.run(["packwiz", "refresh"])

if __name__ == "__main__":
    main()
