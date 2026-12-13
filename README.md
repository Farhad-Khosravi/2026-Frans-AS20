# Linux RECON Script

**Bash | Linux | Cybersecurity | 2026**

[Svenska](#svenska) | [English](#english) | [Kommandon / Commands](#kommandon--commands) | [Filstruktur / Repository Structure](#filstruktur--repository-structure) | [Skärmdump / Screenshot](#skärmdump--screenshot)

---

## Svenska

### Om projektet

Ett grundläggande RECON-skript skrivet i Bash, utvecklat som ett utbildningsprojekt inom Linux, skriptprogrammering och cybersäkerhet.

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

A basic Linux reconnaissance (RECON) script written in Bash, developed as an educational project in Linux, scripting and cybersecurity.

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

## Kommandon / Commands

| Kommando / Command | Svenska | English |
|---|---|---|
| `date` | Datum och tid | Date and time |
| `uname -a` | System- och kernelinformation | System and kernel information |
| `hostname` | Datornamn | Hostname |
| `uptime` | Drifttid och systembelastning | System uptime and load |
| `whoami` | Aktuell användare | Current user |
| `id` | Användar-ID och grupptillhörigheter | User ID and group memberships |
| `lscpu` | Processorinformation | CPU information |
| `free -h` | Minnesanvändning | Memory usage |
| `df -h /` | Diskutrymme för rotfilsystemet | Root filesystem disk usage |
| `ps aux` | Information om processer | Running processes |
| `sudo -V` | Installerad Sudo-version | Installed Sudo version |
| `ifconfig -a` | Nätverksgränssnitt | Network interfaces |
| `ip route` | Routingtabell | Routing table |
| `ss -tuln` | Lyssnande TCP- och UDP-portar | Listening TCP and UDP ports |

Ytterligare kommandon som `grep`, `sed` och `awk` används för att filtrera och formatera den insamlade informationen.

Additional commands such as `grep`, `sed` and `awk` are used to filter and format the collected information.

---

## Filstruktur / Repository Structure

| Fil / File | Svenska | English |
|---|---|---|
| `README.md` | Tvåspråkig projektdokumentation | Bilingual project documentation |
| `script.sh` | RECON-skript skrivet i Bash | Bash reconnaissance script |
| `dump.png` | Skärmdump av skriptets utdata | Screenshot of the script output |
| `.gitignore` | Regler för att exkludera genererade och oönskade filer | Rules for excluding generated and unwanted files |

---

## Skärmdump / Screenshot

Exempel på skriptets utdata vid körning i Kali Linux.

Example of the script output when running on Kali Linux.

![RECON-skriptets utdata i Kali Linux / RECON script output in Kali Linux](dump.png)

---

Utvecklat som ett utbildningsprojekt inom Bash, Linux och cybersäkerhet.

Developed as an educational project in Bash, Linux and cybersecurity.

---

## Kommitsignering / Commit Signing

Nya lokala commits signeras kryptografiskt med en dedikerad
Ed25519-nyckel för att stärka autenticitet och integritet.

New local commits are cryptographically signed using a dedicated
Ed25519 key to strengthen authenticity and integrity.
