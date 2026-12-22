import platform

system = platform.system()

if system == "Windows":
    # Fortsätt med Windows-specifik kod
    print("Windows upptäckt. Scriptet fortsätter..")

elif system == "Linux":
    print("Linux upptäckt. Detta script är avsett för Windows.")
    exit()

elif system == "Darwin":
    print("macOS upptäckt. Detta script är avsett för Windows.")
    exit()

else:
    print(f"Okänt operativsystem ({system}). Detta script är avsett för Windows. Avbryter körning.")
    exit()

# Skriv AV test signaturen baserad på EICAR-testfil, innehållet är helt ofarligt och kommer inte att skada systemet.

import hashlib

# Använd raw string (r"...") så att \P bevaras exakt byte för byte
eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

# Beräkna SHA-256 IOC och skriv ut en klickbar länk till VirusTotal
sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()
print(f"[*] EICAR SHA-256 : {sha256_hash}")
print(f"[*] VirusTotal    : https://www.virustotal.com/gui/file/{sha256_hash}")

from pathlib import Path

filnamn = Path.home() / "Downloads" / "AV-TEST-NOT-DANGEROUS.txt"

try:
    with open(filnamn, "x", encoding="utf-8") as f:
        f.write(eicar_str)

    print(f"[*] Testfil skapad: {filnamn}")

except FileExistsError:
    print("[!] Testfilen finns redan.")
    exit(1)

except OSError as e:
    print(f"[!] Kunde inte skapa testfilen: {e}")
    exit(1)

import time

# Vänta några sekunder på AV/EDR-respons
time.sleep(3)

try:
    with open(filnamn, "r", encoding="utf-8") as f:
        fil_innehåll = f.read()

    if fil_innehåll == eicar_str:
        print("[!] Testfilen finns kvar och kan läsas.")
        print("[!] EICAR-signaturen är oförändrad.")
    else:
        print("[!] Testfilens innehåll har förändrats.")

except FileNotFoundError:
    print("[+] Testfilen finns inte längre kvar.")
    print("[+] AV/EDR kan ha tagit bort eller karantänsatt filen.")

except PermissionError:
    print("[!] Åtkomst till testfilen nekades.")

except Exception as e:
    print(f"[!] Ett oväntat fel uppstod: {e}")