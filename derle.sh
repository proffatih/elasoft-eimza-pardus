#!/bin/bash
# .deb paketini olusturur: ./derle.sh  ->  elasoft-eimza_<surum>_all.deb
set -euo pipefail
cd "$(dirname "$0")"
S=$(awk '/^Version:/{print $2}' paket/DEBIAN/control)
mkdir -p paket/usr/share/doc/elasoft-eimza
gzip -9n -c changelog > paket/usr/share/doc/elasoft-eimza/changelog.gz
cp LICENSE paket/usr/share/doc/elasoft-eimza/copyright
chmod 755 paket/usr/bin/elasoft-eimza
find paket -type d -exec chmod 755 {} +
find paket -type f ! -path paket/usr/bin/elasoft-eimza ! -path paket/usr/share/elasoft-eimza/javaws-eimza ! -path "paket/DEBIAN/post*" ! -path "paket/DEBIAN/pre*" -exec chmod 644 {} +
dpkg-deb --root-owner-group --build paket "elasoft-eimza_${S}_all.deb"
sha256sum "elasoft-eimza_${S}_all.deb"
