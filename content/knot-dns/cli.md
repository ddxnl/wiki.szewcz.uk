+++
title = "Przydatne komendy CLI"
+++

Działania na CLI wymagają następujących uprawnień:
- `root`
- działanie przez użytkownika w grupie knot
- działanie przez użytkownika `knot`

### Wygenerowanie klucza TSIG (np. do rfc 2136)
```bash
keymgr -t wiki hmac-sha256
```
wynik do wklejenia w sekcji `key` configu.

# Działania na strefach

### Tworzenie transakcji
```bash
knotc zone-begin domena.com
```

### Dodawanie rekordów
```bash
knotc zone-set domena.com <ewentualnie subdomena> [TYP] [TREŚĆ]
```
Czyli na przykład:
```bash
knotc zone-set szewcz.uk wiki A 1.1.1.1
```
```bash
knotc zone-set szewcz.uk MX 10 smtp.szewcz.uk
```

### Usuwanie rekordów
```bash
knotc zone-unset <ewentualnie subdomena> <ew. TYP> <ew. TREŚĆ>
```
Przez zone-unset można usunąć zarówno pojedynczy rekord, wszystkie rekordy określonego typu, jak i wszystkie rekordy powiązane z (sub)domeną.

[^1]
```bash
knotc zone-unset szewcz.uk wiki A 1.1.1.1
```

[^1]: usuwa rekord A o określonej wartości dla subdomeny `wiki` w domenie `szewcz.uk`.


[^2]
```bash
knotc zone-unset szewcz.uk wiki A
```

[^2]: usuwa każdy rekord A dla subdomeny `wiki` w domenie `szewcz.uk`.

[^3]
```bash
knotc zone-unset szewcz.uk wiki
```

[^3]: usuwa każdy rekord dla subdomeny `wiki` w domenie `szewcz.uk`.

### Sprawdzanie zmian podczas transakcji 
```bash
knotc zone-diff szewcz.uk
```
### Zapisywanie strefy [^4]
[^4]: automatycznie spowoduje wysłanie notify do slave'ów
```bash
knotc zone-commit szewcz.uk
```
