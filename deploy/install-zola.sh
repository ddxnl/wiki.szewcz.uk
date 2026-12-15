#!/bin/sh
# Instaluje Zolę w katalogu głównym repo (używane przez installCommand w vercel.json).
#
# Wbudowany preset Zoli na Vercelu instaluje starą wersję, a motyw wiki-like wymaga
# Zoli >= 0.23.0, więc pobieramy własną binarkę. To statyczna binarka musl, niezależna
# od wersji glibc w obrazie budującym Vercela.
#
# Aktualizacja: zmień VERSION i SHA256 (suma archiwum z GitHub Releases:
#   gh release view vVERSION -R getzola/zola --json assets \
#     -q '.assets[] | select(.name | test("x86_64-unknown-linux-musl")) | .digest')
set -eu

VERSION="0.23.6"
SHA256="7d77a4220a4f699cba2fc0e0c7859f780e887e269159ad4fab90e11ea16c906f"
URL="https://github.com/getzola/zola/releases/download/v${VERSION}/zola-v${VERSION}-x86_64-unknown-linux-musl.tar.gz"

curl -fsSL "$URL" -o zola.tar.gz
echo "${SHA256}  zola.tar.gz" | sha256sum -c -
tar -xzf zola.tar.gz zola
rm zola.tar.gz
./zola --version
