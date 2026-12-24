# 2>&1 and &| &|> &|< keep stdout and stderr in the order they were written, also when a line is written in pieces
cat > mix <<'X'
#!/bin/bash
for i in {1..40}; do printf "$1" >&2; printf '%s' $i; printf ' end\n' >&2; echo out$i; done
exit 3
X
chmod +x mix
./mix "a b" > want 2>&1
cat > p.gsh <<'X'
./mix "a b" 2>&1 > r1
./mix "a b" > r2 2>&1
./mix "a b" &| cat > r3
./mix "a b" &|> cat > r4 | cat > r5
cat > r6 &|< ./mix "a b"
./mix "a b" > $zqmix 2>&1
File.Save(Env["PWD"] &/ "r7", $zqmix)
vardel zqmix
sub zqboth()
  for i as integer = 1 to 5
    print #file.err, "err";;
    flush #file.err
    print "out"; i
    flush
  next
end
!zqboth 2>&1 | cat
./mix "a b" 2>&1 > r8
print "status ";$?
X
$GSH p.gsh
for i in {1..8}; do cmp want r$i && echo r$i same; done
