# Exercise 2 – Hashing and Password Security

I tested an 11-digit password policy using ten randomly generated passwords.
My partner recovered **all ten passwords in 39 minutes and 58 seconds**.

All ten passwords were synthetic. No real account credentials were used.

## Password policy and test data

| Property | Value |
|---|---|
| Password length | 11 characters |
| Allowed characters | Digits 0–9 |
| Random selection | Python’s `secrets.choice` |
| Passwords per run | 10 |
| Hash function | MD5 (Message Digest Algorithm 5) |
| Salt | None |

## Usage

### Generate a new set of test hashes

I used Python 3 on Kali Linux in a VMware virtual machine. The generator
uses only the Python standard library and takes no command-line arguments.

From the root of the `2026-Frans-AS20` repository, run the following command.

```bash
python3 2-mini-hash/safe-hash.py
```

The script prints ten MD5 hashes, one per line. It never prints the
plaintext passwords. Each run generates fresh test data and leaves the
submitted `my_passwords.txt` file unchanged.

### Run the Hashcat assessment

The `crack-hash.sh` script uses Hashcat to test MD5 hashes against a specified password mask.

The script accepts two optional arguments:

- **HASH_FILE:** Path to the file containing MD5 hashes.
- **MASK:** Defines the password format and length.

From the root of the `2026-Frans-AS20` repository, run:

```bash
./2-mini-hash/crack-hash.sh 2-mini-hash/my_passwords.txt '?d?d?d?d?d?d?d?d?d?d?d'
```

The mask contains eleven `?d` placeholders. Each represents one digit from 0 to 9.

This means Hashcat tests all possible 11-digit numerical passwords, including those beginning with zero.

#### Hashcat options

| Option | Purpose |
|---|---|
| `-m 0` | Selects MD5 as the hash algorithm |
| `-a 3` | Selects mask-based brute-force |
| `-O` | Enables optimized kernels |
| `-w 3` | Selects a higher workload profile |
| `--force` | Bypasses certain Hashcat warnings and checks |
| `--show` | Displays previously recovered passwords |

The `--force` option is included in the supplied exercise script. It should generally be avoided unless necessary because it bypasses important compatibility warnings.

#### View recovered passwords

After the attack, the script automatically executes Hashcat's `--show` command.

Recovered passwords are displayed in the following format:

```text
MD5_HASH:RECOVERED_PASSWORD
```

Hashcat stores recovered passwords in its potfile, allowing previously recovered results to be displayed without repeating the attack.

To manually display recovered passwords, run:

```bash
hashcat -m 0 2-mini-hash/my_passwords.txt --show
```

#### Requirements

The script requires:

- Kali Linux or another compatible Linux distribution.
- Hashcat installed and available in the terminal.
- A compatible OpenCL, CUDA, or HIP computing runtime.
- A text file containing MD5 hashes.

For this exercise, Hashcat was executed using CPU-based OpenCL through PoCL inside a VMware virtual machine.

#### Findings

The exercise demonstrated that password length alone does not guarantee security.

Although the generated passwords contained 11 characters, they consisted exclusively of digits. This limited the search space to:

**10^11 = 100,000,000,000 possible combinations.**

The use of unsalted MD5 also made the hashes suitable for rapid offline testing.

My partner successfully recovered all ten passwords in **39 minutes and 58 seconds**.

These findings apply specifically to the tested password policy and hashing method. They do not represent the security of all 11-character passwords.

## Files in this directory

| File | Purpose |
|---|---|
| `safe-hash.py` | Python script that generates synthetic passwords and prints their hashes |
| `my_passwords.txt` | The ten hashes submitted for peer review |
| `crack-hash.sh` | Bash script for the password assessment |
| [`pwned.png`](pwned.png) | Screenshot of my partner’s result |
| `ssm-pin2.py` | My Python submission for Bonus 1 |
| `README.md` | Password policy, generator instructions and findings |

## Peer review and findings

My partner submitted the screenshot and a short report through
[pull request #1](https://github.com/Farhad-Khosravi/2026-Frans-AS20/pull/1).
I reviewed the submission and merged it into `main`. The original report
appears at the end of this page.

The password policy specified both a length and a character set. Each
password was 11 characters long, but every character had to be a digit.
The exercise also used unsalted MD5, which is unsuitable for storing
real account passwords.

We tested one policy with one hash function. The recorded time describes
that test alone. It cannot tell us how much each factor affected the result.

## Bonus 1 – SSM-PIN2

I solved the SSM-PIN2 challenge from Säkerhets-SM using `ssm-pin2.py`.
The challenge explored how repeated hashing affects the protection of a
short numeric PIN. It illustrated the distinction between the rules for
choosing a PIN and the method used to store it.

## Bonus 2: Dictionary attack against yescrypt with John the Ripper

### Purpose and lab setup

This exercise tests a yescrypt password hash using John the Ripper and the RockYou wordlist, then automates the workflow in a Bash script.

I used a dedicated test account named `kali2` with the lab password `kali`. This adapts the assignment’s example so that my normal `kali` account and its password remain unchanged. All testing was performed locally in my own Kali VM.

Only the test account’s records were extracted. The working files were stored in `~/lab-john/`, outside the Git repository.

### Hash format and preparation

A yescrypt shadow record has this general structure:

```text
username:$y$parameters$salt$digest:...
```

Here, `parameters`, `salt`, and `digest` are placeholders rather than actual hash values.

The username is the first colon-separated field. The second field contains the complete password-hash string: `$y$` identifies yescrypt, followed by the parameter field, salt, and digest. The remaining colon-separated fields contain password-age and policy information.

For the manual test, I combined the filtered account records using:

```bash
unshadow kali2.passwd kali2.shadow > kali2.john
```

This prepared an input file containing only the lab account.

### How the script works

The script is named `crack-yescrypt.sh`. It accepts either a readable file containing shadow records or a single shadow record supplied as a quoted argument. It does not contain a hardcoded target username, password, or expected result.

The script uses `awk` to extract the username and complete hash from records beginning with the yescrypt prefix `$y$`. It writes these fields to a private temporary working file.

It then checks for `/usr/share/wordlists/rockyou.txt`. If only the compressed `.gz` version exists, it extracts a temporary copy. If neither version is available, it stops with an installation hint.

Finally, it runs John with `--format=crypt` and the RockYou wordlist, then displays the result using `john --show --format=crypt`. A cleanup trap removes the temporary working directory when the script exits. John’s normal saved-results file is not deleted.

The script processes the supplied input; it does not automatically read `/etc/shadow` or change account passwords.

### Usage

From the `2-mini-hash/` directory:

```bash
chmod +x crack-yescrypt.sh
./crack-yescrypt.sh ~/lab-john/kali2.shadow
```

The example requires the locally prepared lab input file. That file is not included in the repository.

### Results

The initial manual dictionary attack recovered the lab password after **9 minutes and 20 seconds**, as reported by John.

The subsequent script test used `kali2.shadow` as input and displayed:

```text
kali2:kali

1 password hash cracked, 0 left
```

During the script test, John reported that the hash was already present in its saved results and that no password hashes remained to crack. The script therefore reused the result from the manual run rather than repeating the dictionary attack. The 9-minute-20-second measurement belongs to the manual run, not the later script test.

### Conclusion

The exercise demonstrates that yescrypt makes individual password guesses more expensive, but a weak password can still be recovered when it appears in the tested wordlist.

The submission contains the reusable script and this documentation. Personal credentials, exported shadow records, and John’s pot file are excluded.

---

## PWNED! 🔓

All 10 password hashes successfully cracked!

- Hash algorithm: MD5
- Password length: 11 digits
- Recovered: 10/10
- Cracking time: 39 minutes, 58 seconds

![Pwned](pwned.png)

Cracked by: Jonathan Bornhed
