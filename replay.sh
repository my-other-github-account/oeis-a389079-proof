#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p OMAStatements
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/6688371a533de89d088dadb49e17d23beee0c829/statements/oeis-a389079.lean -o OMAStatements/S_oeis_a389079.lean
printf '%s  %s\n' 7e838575f0cf4d279adccf39ba3c3d04b9ffea3fa4977232996558d2f1c60069 OMAStatements/S_oeis_a389079.lean e5c7b25b0156dca8c08c2fd7a9e77ae123001492d5d2d09a7c7ec79b2730159e oeis-a389079.lean | sha256sum -c -
export LEAN_PATH="$PWD:${LEAN_PATH:-}"
lean -o OMAStatements/S_oeis_a389079.olean OMAStatements/S_oeis_a389079.lean
lean -o Checked.olean oeis-a389079.lean
printf 'import Checked\n#print axioms OMA.solution\n' | lean --stdin
