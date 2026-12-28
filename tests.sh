#!/bin/sh
# Construit l'analyseur puis lance tous les tests / Builds the parser, then runs every test.
# Prérequis / Requires: JDK 17+, lib/javacc.jar
cd "$(dirname "$0")" || exit 1
[ -f lib/javacc.jar ] || { echo "lib/javacc.jar manquant / missing"; exit 1; }
rm -rf build && mkdir build
java -cp lib/javacc.jar jjtree -GRAMMAR_ENCODING=UTF-8 -OUTPUT_DIRECTORY=build src/Glitch.jjt >/dev/null &&
java -cp lib/javacc.jar javacc -GRAMMAR_ENCODING=UTF-8 -OUTPUT_DIRECTORY=build build/Glitch.jj >/dev/null &&
javac -encoding UTF-8 -nowarn -d build build/*.java || exit 1
fail=0
for f in tests/valides/*.glitch; do
  if java -cp build Glitch "$f" >/dev/null 2>&1; then echo "OK    $f"; else echo "ECHEC $f"; fail=1; fi
done
for f in tests/invalides/*.glitch; do
  if java -cp build Glitch "$f" >/dev/null 2>&1; then echo "ECHEC $f"; fail=1; else echo "OK    $f"; fi
done
exit $fail
