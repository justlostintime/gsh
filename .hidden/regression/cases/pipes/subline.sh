# a line starting with a sub is a command line when it has a pipe or a redirect, no ! needed; other lines stay calls
cat > p.gsh <<'X'
sub zqs(...)
  dim a as string
  for each v as variant in param.all
    a &= "[" & v & "]"
  next
  print "out"; a
  flush
  print #file.err, "err"; a
  flush #file.err
end
sub zqin(optional tag as string = "in")
  dim b as string
  while not eof()
    try line input b
    if error then break
    print tag;":";b
  wend
end
sub zqwho()
  print If($zqpid = application.id, "same process", "other process")
  $zqpid = application.id
end
print "1 pipes"
zqs a "b c" 2>&1 | tr a-z A-Z
zqs a &| cat -n
zqs a &|> cat > f1 | tr a-z A-Z
cat f1
zqin T |< echo fed
zqs a|tr a-z A-Z 2> /dev/null
print "2 redirects"
zqs a > f2 2> f3
zqs b >> f2 2>> f3
cat f2 f3
zqs c > f4 2>&1
cat f4
zqs d > $zqv &> $zqe
print $zqv;$zqe;
zqin < f2
zqin X <<< "a string"
zqs e !> $zqr > /dev/null 2>&1
print "status "; $zqr
print "3 calls"
$zqpid = 0
zqwho
zqwho
zqs "a|b>c" (3 > 2)     ' a comment | > with operators
zqwho
zqwho | cat
print "4 and or"
zqs a > /dev/null 2>&1 && echo and
zqs a 2>&1 | grep nothere || zqs b 2>&1 | cat
if true then
  zqs block 2>&1 | cat
  zqs a > /dev/null 2>&1 && zqs c 2>&1 | cat
endif
print "5 stored sub"
lprint one two | tr a-z A-Z
lprint three > f5
cat f5
vardel zqpid, zqv, zqe, zqr
X
$GSH p.gsh
echo "6 cd"
mkdir d1
printf '%s\n' 'cd d1 | cat' | $GSH
printf '%s\n' 'cd d1 > f6' | $GSH
[ -e f6 ] && echo "f6 written"
printf '%s\n' 'cd d1 && pwd > f7' 'cat f7' | $GSH
