+++
title = "Knot DNS"
+++

[Knot DNS](https://www.knot-dns.cz/), - autorytatywny serwer DNS[^1] aka. nameserver/NS rozwijanym przez CZ.NIC. Oficialną dokumentację znajdziesz [tu](https://www.knot-dns.cz/documentation/).

[^1]:serwer przechowujący rekordy dla określonych domen, działając jako punkt odniesienia dla adresów IP i rekordów DNS.

## Wstępna konfiguracja
### Wyłączenie wyświetlania przez serwer informacji o hoscie i wersji knota
W `/etc/knot/knot.conf` dopisz do sekcji `server`:
```conf
identity: ""
version: ""
```

## Przydatne linki
- Dodawanie repozytoriów [cz.nic](https://nic.cz) do APT w celu osiągnięcia jak najnowszych wersji knota prosto od producenta: [tutaj](https://pkg.labs.nic.cz/doc/?project=knot-dns)