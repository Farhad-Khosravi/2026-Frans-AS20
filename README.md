# Linux RECON Script

**Frans Schartaus Handelsinstitut | IT & Cybersecurity Specialist | Applied Script (AS20) | 2026**

[Svenska](#svenska) | [English](#english) | [Commands / Kommandon](#commands--kommandon) | [Screenshot](#screenshot)

---

## Svenska

### Om projektet

Ett grundläggande RECON-skript skrivet i Bash, utvecklat som en del av kursen Applied Script inom utbildningen IT- och cybersäkerhetsspecialist vid Frans Schartaus Handelsinstitut.

Skriptet använder 14 informationsinsamlande kommandon för att identifiera och presentera information inom fem områden:

- Systeminformation
- Användarinformation
- Hårdvara och lagring
- Processer och programvara
- Nätverksinformation

Syftet är att automatisera insamling av grundläggande systeminformation som kan användas vid systemadministration, felsökning och säkerhetsanalys.

Skriptet har tvåspråkiga rubriker och beskrivningar på svenska och engelska.

### Körning

Skriptet är utvecklat och testat i Kali Linux.

Gör skriptet körbart vid behov:

```bash
chmod +x script.sh
```

Kör sedan skriptet:

```bash
./script.sh
```

Skriptet behöver inte köras som root och ändrar inga system- eller nätverksinställningar.

---

## English

### About the project

A basic Linux reconnaissance (RECON) script written in Bash, developed as part of the Applied Script course within the IT and Cybersecurity Specialist programme at Frans Schartaus Handelsinstitut, Sweden.

The script uses 14 information-gathering commands to identify and present information across five categories:

- System information
- User information
- Hardware and storage
- Processes and software
- Network information

Its purpose is to automate the collection of basic system information for system administration, troubleshooting and security analysis.

The script features bilingual headings and descriptions in Swedish and English.

### Usage

The script was developed and tested on Kali Linux.

Make the script executable if necessary:

```bash
chmod +x script.sh
```

Run the script:

```bash
./script.sh
```

The script does not require root privileges and does not modify system or network settings.

---

## Commands / Kommandon

| Command | Svenska | English |
|---|---|---|
| `date` | Datum och tid | Date and time |
| `uname -a` | System- och kernelinformation | System and kernel information |
| `hostname` | Datornamn | Hostname |
| `uptime` | Drifttid och systembelastning | System uptime and load |
| `whoami` | Aktuell användare | Current user |
| `id` | Användar-ID och grupper | User ID and group memberships |
| `lscpu` | Processorinformation | CPU information |
| `free -h` | Minnesanvändning | Memory usage |
| `df -h /` | Diskutrymme | Root filesystem disk usage |
| `ps aux` | Information om processer | Running processes |
| `sudo -V` | Installerad Sudo-version | Installed Sudo version |
| `ifconfig -a` | Nätverksgränssnitt | Network interfaces |
| `ip route` | Routingtabell | Routing table |
| `ss -tuln` | Lyssnande TCP- och UDP-portar | Listening TCP and UDP ports |

Additional commands such as `grep`, `sed` and `awk` are used to filter and format the collected information.

## Repository structure / Filstruktur

| File | Description |
|---|---|
| `README.md` | Bilingual project documentation |
| `script.sh` | Bash reconnaissance script |
| `dump.png` | Screenshot of the script in action |
| `.gitignore` | Rules for excluding generated and unwanted files |

## Screenshot

Example of the script running in Kali Linux.

![Linux RECON script running in Kali Linux](dump.png)

---

Developed as an educational project in Bash scripting, Linux and cybersecurity.
