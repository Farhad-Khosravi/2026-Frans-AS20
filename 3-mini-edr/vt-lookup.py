import json
import os
import re
from urllib.error import HTTPError
from urllib.request import Request, urlopen

# Retrieve the VirusTotal API key from the environment variable
api_key = os.getenv("VT_API_KEY", "").strip()

# Check that the API key is available
if not api_key:
    print("[!] Environment variable VT_API_KEY is missing or empty.")
    raise SystemExit(1)

# Request a SHA-256 hash from the user
sha256_hash = input("Enter a SHA-256 hash: ").strip()

# Validate the SHA-256 hash format
if not re.fullmatch(r"[0-9a-fA-F]{64}", sha256_hash):
    print("[!] Invalid SHA-256 hash.")
    print("[!] Expected exactly 64 hexadecimal characters.")
    raise SystemExit(1)

# Construct the VirusTotal API endpoint
url = f"https://www.virustotal.com/api/v3/files/{sha256_hash}"

# Prepare the HTTP GET request
request = Request(url, method="GET")

# Add the API key to the request header
request.add_unredirected_header("x-apikey", api_key)

# Send the request and read the file report
try:
    with urlopen(request, timeout=15) as response:
        if response.status != 200:
            print(f"[!] Unexpected HTTP status {response.status}.")
            raise SystemExit(1)

        report = json.load(response)
        print("[+] HTTP 200 - File report received.")

except HTTPError as e:
    if e.code == 401:
        print("[!] HTTP 401 - Check your API key and account activation.")
    elif e.code == 404:
        print("[!] HTTP 404 - No report found for this hash.")
    elif e.code == 429:
        print("[!] HTTP 429 - Rate limit or quota reached. Try again later.")
    else:
        print(f"[!] VirusTotal returned HTTP {e.code}.")
    raise SystemExit(1)

except OSError:
    print("[!] Connection failed or timed out.")
    raise SystemExit(1)

except ValueError:
    print("[!] Could not process the request or the JSON response.")
    raise SystemExit(1)

# Extract the latest detection counts
try:
    stats = report["data"]["attributes"]["last_analysis_stats"]
    malicious = stats["malicious"]
    suspicious = stats["suspicious"]
    harmless = stats["harmless"]
    undetected = stats["undetected"]

except (KeyError, TypeError):
    print("[!] The report is missing analysis statistics.")
    raise SystemExit(1)

# Display the results
print("\n=== VirusTotal detection summary ===")
print(f"SHA-256    : {sha256_hash}")
print(f"Malicious  : {malicious}")
print(f"Suspicious : {suspicious}")
print(f"Harmless   : {harmless}")
print(f"Undetected : {undetected}")