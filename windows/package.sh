#!/bin/sh
# Build a standalone Windows bundle of the installed qalculate-gtk and an NSIS installer.
# Run in an MSYS2 UCRT64 shell from the repository root, after "make install" (prefix /ucrt64).
# Output: $OUT/Qalculate (bundle) and $OUT/Qalculate-<version>-win11-setup.exe (OUT defaults to windows/dist)
set -e

P=/ucrt64
VERSION=$(sed -n 's/^AC_INIT(\[[^]]*\],\[\([^]]*\)\].*/\1/p' configure.ac)
# makensis cannot read paths over 260 characters: set OUT to a short directory if the checkout is deep
OUT=${OUT:-windows/dist}
D=$OUT/Qalculate

rm -rf "$D"
mkdir -p "$D/bin" "$D/lib" "$D/share/glib-2.0" "$D/share/icons"

cp "$P/bin/qalculate-gtk.exe" "$P/bin/qalc.exe" "$D/bin/"
cp -r "$P/lib/gdk-pixbuf-2.0" "$D/lib/"
cp -r "$P/share/glib-2.0/schemas" "$D/share/glib-2.0/"
cp -r "$P/share/icons/Adwaita" "$P/share/icons/hicolor" "$D/share/icons/"
cp -r "$P/share/qalculate" "$D/share/"
[ -d "$P/share/qalculate-gtk" ] && cp -r "$P/share/qalculate-gtk" "$D/share/"
for l in "$P"/share/locale/*/LC_MESSAGES/qalculate-gtk.mo "$P"/share/locale/*/LC_MESSAGES/libqalculate.mo "$P"/share/locale/*/LC_MESSAGES/gtk30.mo; do
	[ -f "$l" ] || continue
	t="$D/share/locale/${l#$P/share/locale/}"
	mkdir -p "$(dirname "$t")" && cp "$l" "$t"
done
cp COPYING "$D/"

# every DLL from the prefix that the programs or pixbuf loaders link to
for f in "$D"/bin/*.exe "$D"/lib/gdk-pixbuf-2.0/2.10.0/loaders/*.dll; do
	ldd "$f" | awk '{print $3}' | grep -i "^$P/bin/" || true
done | sort -u | while read -r dll; do cp -n "$dll" "$D/bin/"; done

makensis -NOCD -DVERSION="$VERSION" -DSRCDIR="$D" -DOUTFILE="$OUT/Qalculate-$VERSION-win11-setup.exe" windows/installer.nsi
