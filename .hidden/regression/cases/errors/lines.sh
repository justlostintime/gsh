# gsh -g: the errors of a running script name the script and its line (main lines, a block, a sub, a sub in a sub,
# a compiled script); GSH_DEBUG and the global gsh_debug do the same
cat > zqmain <<'X'
#!/usr/bin/env gsh
' note

for i as integer = 1 to 2

  print 5 / (i - 2)
next
X
cat > zqsubs <<'X'
#!/usr/bin/env gsh
sub zqinner(n as integer)

  dim c as collection

  print c["x"].Name
end

sub zqouter(n as integer)
  zqinner(n)
end

zqouter 3
X
cat > zqglobal <<'X'
#!/usr/bin/env gsh
$gsh_debug = true

print 3 / (len("a") - 1)
X
cat > zqcompiled <<'X'
#!/usr/bin/env -S gsh -u --

Public Sub Main()

  Print 1 / (Len("a") - 1)

End
X
$GSH -g zqmain 2>&1 | grep Division
GSH_DEBUG=1 $GSH zqmain 2>&1 | grep Division
$GSH zqmain 2>&1 | grep Division | sed 's/ Where.*//'
$GSH -g zqsubs 2>&1 | grep Null
$GSH zqsubs 2>&1 | grep Null
$GSH zqglobal 2>&1 | grep Division
/usr/bin/gsh -u -g -- zqcompiled 2>&1 | head -1
