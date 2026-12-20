# Övning 2 – Hashning och lösenordssäkerhet

## English summary

In this exercise, I explore password security, cryptographic
hash functions and password policies using Python and Kali Linux.

All passwords used in this exercise are randomly generated
synthetic test data.

---

## Om övningen

I denna övning undersöker jag hur hashfunktioner fungerar
och vilken betydelse lösenordspolicyer har för
informationssäkerheten.

Jag använder Python för att generera syntetiska testdata
och Git och GitHub för versionshantering och dokumentation.

## Lösenordspolicy

| Egenskap | Värde |
|---|---|
| Lösenordslängd | 11 tecken |
| Tillåtna tecken | Siffror (0–9) |
| Genereringsmetod | Slumpmässigt med `secrets.choice` |
| Hashfunktion | MD5 (Message Digest Algorithm 5) |
| Salt | Inget |
| Antal lösenord per körning | 10 |

## Säkerhetsanmärkning

MD5 används uteslutande i utbildningssyfte i denna övning.
Metoden är olämplig för lagring av riktiga användarlösenord.
---

## PWNED! 🔓

All 10 password hashes successfully cracked!

- Hash algorithm: MD5
- Password length: 11 digits
- Recovered: 10/10
- Cracking time: 39 minutes, 58 seconds

![Pwned](pwned.png)

Cracked by: Jonathan Bornhed
