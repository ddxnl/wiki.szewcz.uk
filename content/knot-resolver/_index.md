+++
title = "Knot Resolver"
+++

[Knot Resolver](https://www.knot-resolver.cz/), - rekursywny serwer DNS rozwijanym przez CZ.NIC. Oficialną dokumentację znajdziesz [tu](https://www.knot-resolver.cz/documentation/).

## Przydatne linki
- Dodawanie repozytoriów [cz.nic](https://nic.cz) do APT w celu osiągnięcia jak najnowszych wersji knota prosto od producenta: [tutaj](https://pkg.labs.nic.cz/doc/?project=knot-resolver)

## Usuwanie cache'u dla określonej domeny
```bash
kresctl cache clear szewcz.uk
```