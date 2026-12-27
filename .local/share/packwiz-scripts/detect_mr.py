import os
import hashlib
import urllib.request
import json
import subprocess

MODS_DIR = "mods"

def get_sha1(filepath):
    sha1 = hashlib.sha1()
    with open(filepath, "rb") as f:
        while chunk := f.read(8192):
            sha1.update(chunk)
    return sha1.hexdigest()

for filename in os.listdir(MODS_DIR):
    if not filename.endswith(".jar"):
        continue

    filepath = os.path.join(MODS_DIR, filename)
    file_hash = get_sha1(filepath)
    url = "https://" + "api.modrinth.com/v2/version_file/" + file_hash + "?algorithm=sha1"

    try:
        req = urllib.request.Request(url, headers={"User-Agent": "packwiz-migrator/1.0"})
        with urllib.request.urlopen(req) as resp:
            data = json.loads(resp.read().decode())
            project_id = data["project_id"]
            version_id = data["id"]

            print(f"[НАЙДЕН] {filename} -> Project: {project_id}")

            subprocess.run(
                ["packwiz", "modrinth", "add", "--project-id", project_id, "--version-id", version_id, "-y"],
                check=True
            )

            os.remove(filepath)

    except Exception as e:
        print(f"[ПРОПУЩЕН] {filename} (нет на Modrinth или ошибка: {e})")

print("\nГотово! Выполняю packwiz refresh...")
subprocess.run(["packwiz", "refresh"])
