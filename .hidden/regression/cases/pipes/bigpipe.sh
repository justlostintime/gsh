# a command that prints more than a pipe holds (64 KB) : the other commands of the pipe must be read while the
# last one runs, else all of them wait for each other. A pipe that hangs is stopped after 20 seconds (status 124)
cat > p.gsh <<'X'
sub zqbig()
  for i as integer = 1 to 6000
    print "line";; i;; string(40, "a")
  next
end
print "1 a sub"
zqbig | tail -1
zqbig | wc -l
print "2 programs"
seq 1 200000 | tail -1
seq 1 200000 | cat | cat | tail -1
seq 1 200000 |> tail -1 > $zqb | head -1
print "b=";Trim($zqb)
tail -1 |< seq 1 200000
print "3 nothing lost"
head -c 3000000 /dev/zero | tr "\0" "x" | wc -c
print "4 a reader that stops early"
seq 1 300000 | head -1
print "5 short commands"
for k as integer = 1 to 10
  echo short | cat
next
vardel zqb
print "6 a command in the middle that makes the text longer, or writes many errors"
seq 1 60000 | sed "s/.*/& & & & & & & & & & & &/" | tail -1
seq 1 60000 | sh -c "tee /dev/stderr | tail -1" 2> zqerr | cat
wc -l < zqerr
print "7 a first command that never ends"
yes | head -1
yes | cat | cat | head -1
yes |> head -1 | head -1
print "8 the same in a sub, it runs in gsh itself"
sub zqpipes()
  yes | head -1
  seq 1 60000 | sed "s/.*/& & & & & & & & & & & &/" | tail -1
end
zqpipes
print "gsh goes on"
X
timeout -k 2 20 $GSH p.gsh; echo "status $?"
printf '%s\n' 'lsclasses | tail -1' | timeout -k 2 20 $GSH | cut -c1-20
