#!/bin/sh
set -eu
root=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
ruby "$root/evidence/odd-power.rb" --check-support
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"
mkdir evidence
# A diagonal congruence of the order-four real skew conference matrix.
# Build the phases directly to avoid assuming a normalized input in this test.
ruby -e 'd=[0,1,2,3]; a=[".000","2.02","22.0","202."]; a.each_with_index { |row,i| puts row.chars.map.with_index { |c,j| c=="." ? c : (c.to_i+d[i]+d[j])%4 }.join }' > input-four
cat > inner-two <<'EOF'
1
++
-+
++
+-
-+
++
EOF
for pair in 1/4 3/28 5/244; do
  e=${pair%/*}
  n=${pair#*/}
  ruby "$root/evidence/odd-power.rb" "$e" input-four powered
  cp powered "evidence/seed-$n.txt"
  "$root/build/check" "$n" 1 inner-two
done
