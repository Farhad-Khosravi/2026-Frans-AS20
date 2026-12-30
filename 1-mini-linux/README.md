# Exercise 1 – Linux RECON Script

**Bash | Linux | Cybersecurity | 2026**

[Svenska](#svenska) | [English](#english) | [Kommandon / Commands](#kommandon--commands) | [Filstruktur / Repository Structure](#filstruktur--repository-structure) | [Skärmdump / Screenshot](#skärmdump--screenshot) | [Bonus 1 – LinPEAS](#bonus-1--linpeas-security-checks) | [Bonus 2 – SSH](#bonus-2--ssh-commit-signing-on-github)

---

## Svenska

### Om projektet

Ett grundläggande RECON-skript skrivet i Bash, utvecklat som ett utbildningsprojekt inom Linux, skriptprogrammering och cybersäkerhet.

Skriptet innehåller 14 ursprungliga informationsinsamlande kommandon och två säkerhetskontroller anpassade från LinPEAS. Informationen presenteras inom sex områden:

- Systeminformation
- Användarinformation
- Hårdvara och lagring
- Processer och programvara
- Nätverksinformation
- Säkerhetskontroller (LinPEAS)

Syftet är att automatisera insamling av grundläggande systeminformation som kan användas vid systemadministration, felsökning och säkerhetsanalys samt identifiering av potentiella säkerhetsbrister och felkonfigurationer.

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

The script contains 14 original information-gathering commands and two security checks adapted from LinPEAS. Information is presented across six categories:

- System information
- User information
- Hardware and storage
- Processes and software
- Network information
- Security checks (LinPEAS)

Its purpose is to automate the collection of basic system information for system administration, troubleshooting and security analysis, as well as identifying potential security weaknesses and misconfigurations.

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
| `sysctl` | Kontroll av IP-vidarebefordran | IP forwarding check |
| `ls -ld` | Kontroll av ägarskap och filbehörigheter | Ownership and file permission check |

Ytterligare kommandon som `grep`, `sed` och `awk` används för att filtrera och formatera den insamlade informationen.

Additional commands such as `grep`, `sed` and `awk` are used to filter and format the collected information.

---

## Filstruktur / Repository Structure

| Fil / File | Svenska | English |
|---|---|---|
| `README.md` | Tvåspråkig projektdokumentation | Bilingual project documentation |
| `script.sh` | RECON-skript skrivet i Bash | Bash reconnaissance script |
| `dump.png` | Skärmdump av skriptets utdata | Screenshot of the script output |
| [`.gitignore`](../.gitignore) | Gemensamma regler för filer som Git ska ignorera i hela projektet | Repository-wide rules for files Git should ignore |

---

## Skärmdump / Screenshot

Exempel på skriptets utdata vid körning i Kali Linux.

Example of the script output when running on Kali Linux.

![RECON-skriptets utdata i Kali Linux / RECON script output in Kali Linux](dump.png)

---

## Bonus 1 – LinPEAS Security Checks

Två säkerhetskontroller har anpassats från LinPEAS, ett verktyg inom PEASS-ng för att identifiera potentiella säkerhetsbrister och möjligheter till lokal behörighetseskalering i Linux.

Two security checks have been adapted from LinPEAS, a tool within PEASS-ng designed to identify potential security weaknesses and local privilege escalation opportunities in Linux.

**Källa / Source:** [LinPEAS – PEASS-ng](https://github.com/peass-ng/PEASS-ng/tree/master/linPEAS)

**Version / Release:** [20261207-948540be](https://github.com/peass-ng/PEASS-ng/releases/tag/20261207-948540be)

**Källfil / Source file:** `linpeas.sh`

LinPEAS kördes och analyserades som en vanlig användare utan sudo.

LinPEAS was executed and analysed as a regular user without sudo.

### 1. IP-vidarebefordran / IP Forwarding

**Källrader / Source lines:** 15626–15629

**Originalkommando / Original command:**

```bash
sysctl "$sysctl_var"
```

**Anpassad implementation / Adapted implementation:**

```bash
sysctl net.ipv4.ip_forward net.ipv6.conf.all.forwarding
```

Kontrollen undersöker om vidarebefordran av IPv4- och IPv6-trafik är aktiverad. Oavsiktligt aktiverad vidarebefordran kan innebära en säkerhetsrisk genom att möjliggöra trafik mellan nätverk som ska vara isolerade.

The check determines whether IPv4 and IPv6 traffic forwarding is enabled. Unintentionally enabled forwarding may introduce a security risk by allowing traffic between networks intended to remain isolated.

| Värde / Value | Svenska | English |
|---|---|---|
| `0` | Inaktiverad | Disabled |
| `1` | Aktiverad | Enabled |

LinPEAS använder en loop för att kontrollera flera kernelparametrar. Den anpassade implementationen kontrollerar IPv4- och IPv6-vidarebefordran direkt.

LinPEAS uses a loop to check several kernel parameters. The adapted implementation checks IPv4 and IPv6 forwarding directly.

### 2. Nätverksprofilernas filbehörigheter / Network Profile Permissions

**Källrader / Source lines:** 21024–21025

**Originalkommandon / Original commands:**

```bash
ls -ld "$f"
ls -ld "$ff"
```

**Anpassad implementation / Adapted implementation:**

```bash
ls -ld /etc/NetworkManager/system-connections
ls -ld /etc/NetworkManager/system-connections/*.nmconnection
```

Kontrollen visar ägarskap och filbehörigheter för NetworkManagers konfigurationskatalog och nätverksprofiler. För generösa filbehörigheter kan exponera känslig nätverksinformation och autentiseringsuppgifter för obehöriga användare.

The check displays ownership and file permissions for NetworkManager's configuration directory and network profiles. Excessive file permissions may expose sensitive network information and credentials to unauthorised users.

| Filbehörighet / File permission | Svenska | English |
|---|---|---|
| `600` | Endast ägaren får läsa och skriva | Only the owner can read and write |
| `644` | Andra användare får också läsa | Other users can also read |
| `666` | Alla användare får läsa och skriva | All users can read and write |

Den anpassade implementationen granskar endast ägarskap och filbehörigheter. Filernas innehåll läses inte.

The adapted implementation only examines ownership and file permissions. File contents are not read.

### Testresultat / Test Results

Båda säkerhetskontrollerna testades i Kali Linux utan sudo. Vid testtillfället var IPv4- och IPv6-vidarebefordran inaktiverad. Nätverksprofilernas konfigurationsfiler ägdes av root och hade filbehörigheten `600`.

Both security checks were tested in Kali Linux without sudo. At the time of testing, IPv4 and IPv6 forwarding were disabled. The network profile configuration files were owned by root and had file permissions of `600`.

### Begränsningar / Limitations

Kontrollerna presenterar säkerhetsrelevant information men avgör inte automatiskt om en sårbarhet finns. Resultaten måste bedömas utifrån systemets funktion och avsedda konfiguration.

The checks present security-relevant information but do not automatically determine whether a vulnerability exists. Results must be assessed according to the system's purpose and intended configuration.

Kontrollen av nätverksprofiler förutsätter att NetworkManager används och att användaren kan lista konfigurationskatalogen.

The network profile check assumes that NetworkManager is used and that the user can list the configuration directory.

---

## Bonus 2 – SSH Commit Signing on GitHub

### Syfte / Purpose

Målet var att signera commits lokalt med en SSH-nyckel (Secure Shell) så att GitHub kunde verifiera signaturerna och kontrollera att innehållet var oförändrat sedan signeringen.

The goal was to sign commits locally with a Secure Shell (SSH) key so GitHub could verify the signatures and confirm that the signed content had not changed.

### Skapa ett nyckelpar / SSH Key Generation

Exempel med en platshållare för e-postadressen / Example with a placeholder email address

```bash
ssh-keygen -t ed25519 -C "<email-address>"
```

| Argument | Svenska | English |
|---|---|---|
| `-t` | Anger vilken typ av nyckel som ska skapas. | Selects the type of key to generate. |
| `ed25519` | Väljer Ed25519 som algoritm för digitala signaturer. | Selects Ed25519 as the digital signature algorithm. |
| `-C` | Lägger till en kommentar som gör nyckeln lättare att känna igen. | Adds a comment to help identify the key. |

### Git och GitHub / Git and GitHub Configuration

Git använde den privata nyckeln lokalt för att signera commits. Den publika nyckeln registrerades som **Signing Key** under **Settings → SSH and GPG keys** på GitHub.

Git used the private key locally to sign commits. The public key was registered as a **Signing Key** under **Settings → SSH and GPG keys** on GitHub.

| Git-inställning / Git setting | Svenska | English |
|---|---|---|
| `gpg.format` | Värdet `ssh` anger signaturformatet. | The value `ssh` selects the signature format. |
| `user.signingkey` | Anger vilken nyckel Git ska använda för signering. | Specifies which key Git uses for signing. |
| `commit.gpgsign` | Värdet `true` aktiverar automatisk signering av commits. | The value `true` enables automatic commit signing. |

### Verifiering / Verification Results

GitHub har verifierat signaturerna för båda ändringarna från den 13 december 2026. Öppna en commit och klicka på **Verified** för att se signaturuppgifterna.

GitHub verified the signatures on both commits from 13 December 2026. Open either commit and select **Verified** to inspect the signature details.

| Commit | Ändring / Change | GitHub |
|---|---|---|
| [`b3d9d0a`](https://github.com/Farhad-Khosravi/2026-Frans-AS20/commit/b3d9d0a0664f954692a8ebff55dda7642e877960) | Document commit signing | **Verified** |
| [`62dc22a`](https://github.com/Farhad-Khosravi/2026-Frans-AS20/commit/62dc22a33125bb6b39e7b8432d5485cc35a0ac12) | Add LinPEAS security checks | **Verified** |

Skärmbilden visar GitHubs verifiering av SSH-signaturen för `62dc22a`, den commit som lade till de två LinPEAS-kontrollerna.

The screenshot shows GitHub’s verification of the SSH signature for `62dc22a`, the commit that added both LinPEAS checks.

[![GitHub verifierade SSH-signaturen för 62dc22a / GitHub verified the SSH signature for 62dc22a](ssh-verification-62dc22a.webp)](https://github.com/Farhad-Khosravi/2026-Frans-AS20/commit/62dc22a33125bb6b39e7b8432d5485cc35a0ac12)

---

Utvecklat som ett utbildningsprojekt inom Bash, Linux och cybersäkerhet.

Developed as an educational project in Bash, Linux and cybersecurity.
