# gsh -S : a private segment of its own, <user>gsh-S-<pid>, a copy of the image that is never written; the lines,
# blocks, subs in pipes and runvar of the session all use it; removed when gsh ends, a dead one by the next -S gsh
P="$USER"gsh-S-

# an image with a known variable, made by a normal named segment
cat > mkimg.gsh <<'X'
$zqfromimage = "from the image"
X
$GSHBIN -s zqsimg mkimg.gsh > /dev/null 2>&1
ls ~/vars/zqsimg.image
md5sum ~/vars/zqsimg.image > img.md5

# a segment left by a -S gsh that died : removed by the next one
touch /dev/shm/${P}4194305 /dev/shm/${P}4194305Col

cat > s.gsh <<'X'
print "segment is private:", sharedmem.NamedMemName Begins "/" & user.name & "gsh-S-"
print "image variable:", $zqfromimage
$zqs = 5
print "line reads back:", $zqs
for i as integer = 1 to 2
  $zqs += i
next
print "after a block:", $zqs
sub zqset(v as string)
  $zqv = v
end
sub zqshow()
  print "zqshow sees:", $zqv
end
sub zqget() as string
  return $zqv
end
zqset hello
zqshow
print "expression call:", zqget()
!zqshow | tr a-z A-Z
$zqprog = "print \"runvar sees\", $zqv"
print runvar("zqprog")
compile zqsprog out
  print "compiled, a variable of an earlier run:", sharedmem.exist("zqw")
  $zqw = "inside"
  print "compiled reads back:", $zqw
  print "compiled image variable:", $zqfromimage
end compile
X
mkdir out
$GSHBIN -S -I zqsimg.image s.gsh 2>&1 | grep -v "^Gsh Profile"
echo "-- the compiled script, twice"
$GSHBIN -u out/zqsprog
$GSHBIN -u out/zqsprog | head -1
echo "-- after"
ls /dev/shm | grep -c "^$P"
ls ~/vars | grep -c "^$P"
md5sum --quiet -c img.md5 && echo "image unchanged"
cat > n.gsh <<'X'
print "normal segment has zqs:", sharedmem.exist("zqs")
X
$GSH n.gsh 2>&1 | grep -v "^Gsh Profile"
rm -f ~/vars/zqsimg.image
