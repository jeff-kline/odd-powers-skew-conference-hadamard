#!/bin/sh
set -eu
here=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
ruby "$here/evidence/density-seeds.rb" "$work/evidence"

cd "$work"
cp "$here/evidence/paley.gp" ./paley.gp
for q in 11 19 27 67; do
    cat > inner.gp <<EOF
read("paley.gp");
emit(q)={my(b=inner(q,1));print(q);for(k=1,3,for(r=1,q+1,print(Strchr(vector(q+1,c,if(b[k][r,c]==1,43,45))))))};
iferr(emit($q),e,print(e);quit(1));
quit;
EOF
    gp -fq -D nbthreads=1 inner.gp > "inner-$q"
done
for pair in 74/67 82/67 86/67 118/11 118/19 118/27 206/19 206/27 262/19 262/27 122/19 314/19 362/19 434/11; do
    n=${pair%/*}
    q=${pair#*/}
    "$here/build/check" "$n" "$q" "inner-$q"
done
ruby "$here/evidence/odd-power.rb" 3 "$here/evidence/seed-10.txt" evidence/seed-730.txt
# Inner order 2, with the same three matrix relations. The first token
# identifies the block size minus one for the release reader.
cat > inner-two <<'EOF'
1
++
-+
++
+-
-+
++
EOF
"$here/build/check" 730 1 inner-two
